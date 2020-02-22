From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The result of (nixos-install && nixos-enter) lacks the /tmp directory
Date: Sat, 22 Feb 2020 02:00:40 +0000
Message-ID: <39140.c589905207@nixpkgs.nixlore.dev>
In-Reply-To: <39140@nixpkgs.nixlore.dev>
References: <39140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39140#issuecomment-589905207
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For concreteness: A fix for this problem would cause [this test](https://github.com/chkno/nixpkgs/commit/231467aeae52e72e34a0740b1e8856750778804d) to pass, or at least fail for a different reason.  Currently this test fails with this output:

```
$ nix-build nixos/tests/installer.nix -A simple
...
Can build things in the installed environment
machine: must succeed: nixos-enter -- nix-build ...
machine # setting up /etc...
machine # error: getting status of '/tmp': No such file or directory
machine: output:
error: command `nixos-enter -- nix-build ... failed (exit code 1)
```

[Adding `mkdir --mode 1777 /mnt/tmp` allows the test to continue](https://github.com/chkno/nixpkgs/commit/d0bfdae9a31dcf97f866450b185d8d66b9c40bc7).

---

It looks like `/tmp` is normally created by the `systemd-tmpfiles-setup` systemd service which runs at boot.  Starting up systemd seems out-of-scope for `nixos-enter`.  [Perhaps it should just run `systemd-tmpfiles --create --remove --exclude-prefix=/dev`](https://github.com/NixOS/nixpkgs/pull/80769) like `switch-to-configuration.pl` does.
