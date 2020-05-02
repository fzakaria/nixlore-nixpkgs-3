From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-tmpfiles /tmp cleanup surprises applications and cannot easily be overridden
Date: Sat, 02 May 2020 16:24:26 +0000
Message-ID: <86600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86600
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We found that sometimes the `/tmp/ourservice/ourprogram-temp` dir disappears on our servers.

Our program creates it but then just disappears some days later, leading to a crash.

The reason is that `systemd` ships a [timer](https://github.com/systemd/systemd/blob/db1442260a56963a8aa507787e71b97e5f08f17c/units/systemd-tmpfiles-clean.service) running a [service](https://github.com/systemd/systemd/blob/db1442260a56963a8aa507787e71b97e5f08f17c/units/systemd-tmpfiles-clean.service) that runs `systemd-tmpfiles --clean`. It shows up under `systemctl list-timers`.

It has a default definition to clean `/tmp` ([code](https://github.com/systemd/systemd/blob/db1442260a56963a8aa507787e71b97e5f08f17c/tmpfiles.d/tmp.conf#L10-L12)):

```
# Clear tmp directories separately, to make them easier to override
q /tmp 1777 root root 10d
q /var/tmp 1777 root root 30d
```

This is described in the man page of [`tmpfiles.d`](https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html).

`10d` in the `Age` column means things will be deleted if unchanged for 10 days, which can totally happen in many cases.

The problem is aggravated by the fact that a dir's `mtime` and `ctime` are bumped when its direct contents (dirs and files immediately below it) are changed. But if you have `/tmp/ourservice/ourprogram-temp` and create and delete files in that, then only the times of `ourprogram-temp/` are bumped, the times of the parent dir `/tmp/ourservice/` do not change, because it always only contained the same unchanged contents (1 directory called `ourservice/`). This means that even though the service may continuously create and delete temp files in the subdirectory, systemd will still remove the parent directory.

Overall, I believe the upstream default of `q /tmp 1777 root root 10d` to be a bad default, because it deletes files under the feet of running applications that created them, and most applications do not expect that.

A better default would be `q! /tmp 1777 root root 10d`, which works similarly but is constrained to run only at boot time (the `!` does that).

---

Now, point of this issue is that it is difficult to implement this better default in NixOS.

The systemd upstream `tmpfiles.d` conf files are copied here: 

https://github.com/NixOS/nixpkgs/blob/9c4b22793ee2ff61615acf65f0903280c9b542f5/nixos/modules/system/boot/systemd.nix#L922

Contrary to intuition, you cannot just define

```nix
systemd.tmpfiles.rules = [
  "q! /tmp 1777 root root 10d"
];
```

because that renders out in [`tmpfiles.d/nixos.conf`](https://github.com/NixOS/nixpkgs/blob/9c4b22793ee2ff61615acf65f0903280c9b542f5/nixos/modules/system/boot/systemd.nix#L926-L931), which, confusingly, does not override the upstream default; I believe this to be a systemd bug or a systemd documentation bug, see https://github.com/systemd/systemd/issues/15675.

Next, even if it _did_ override it, it would be unreliable, because as per `tmpfiles.d` man page,

> All configuration files are sorted by their filename in lexicographic order, regardless of which of the directories they reside in. If multiple files specify the same path, the entry in the file with the lexicographically earliest name will be applied.

That means this override would only work because the created `nixos.conf` file name is lexicographically earlier than systemd's default `tmp.conf`, and you could not override other default files that have a file name starting with a letter smaller than `n`.

### My current workaround

```nix
{
# Stop systemd from cleaning /tmp files/dirs older than 10 days
# without constraints, restricting it to that check at boot only.
# The added `!` adds the boot-only, see `man tmpfiles.d` and #1249.
# systemd's default of `q /tmp 1777 root root 10d`, see
#     https://github.com/systemd/systemd/blob/db1442260a56963a8aa507787e71b97e5f08f17c/tmpfiles.d/tmp.conf#L10-L12
# is not good because many programs do not expect that the
# temp dirs they created disappear on them.
#
# The run of `systemd-tmpfiles` can be checked with verbosity like so (from
# https://unix.stackexchange.com/questions/438471/when-are-files-from-tmp-deleted):
#
#     SYSTEMD_LOG_LEVEL=debug systemd-tmpfiles --clean
#
# Note that as of writing, that command has some weird (and apparently
# undocumented) pipe special case logic, so you cannot e.g. `grep` it.
#
# Note thet using `systemd.tmpfiles.rules` here did not work, instead
# we have to override the upstream file, see
# * https://github.com/systemd/systemd/issues/15675
environment.etc."tmpfiles.d/tmp.conf".source =
  lib.mkForce (pkgs.runCommand "tmp-clean-only-on-boot.conf" {} ''
    cp "${pkgs.systemd}/example/tmpfiles.d/tmp.conf" "$out"

    exit=0
    grep 'q /tmp ' "$out" || exit=$?
    if [ $exit -ne 0 ]; then
      >&2 echo "Systemd upstream 'tmpfiles.d/tmp.conf' changed, review override!"
      exit 1
    fi

    substituteInPlace "$out" --replace "q /tmp " "# OVERRIDDEN to clean /tmp only on boot!
    q! /tmp "
  '');
}
```

## Desired solution

* We should make it so that `systemd.tmpfiles.rules` can take precedence over default files, no matter their lexicographical file names.
* We should warn about these things in the docs of `systemd.tmpfiles.rules`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86600
