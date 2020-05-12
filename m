From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd: missing systemd units proc-sys-fs-binfmt_misc.mount
Date: Tue, 12 May 2020 17:15:37 +0000
Message-ID: <87687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87687
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The [source code](https://github.com/NixOS/nixpkgs-channels/blob/f75784a33bd8b6944c18f8543e5fb4648bb7f8f3/nixos/modules/system/boot/systemd.nix#L1038) indicates a dependency on `proc-sys-fs-binfmt_misc.mount`. However, this unit is not automatically included with the help of [`systemd.additionalUpstreamSystemUnits`](https://nixos.org/nixos/manual/options.html#opt-systemd.additionalUpstreamSystemUnits).

It is therefore listed as `not-found`:
```
$ systemctl status proc-sys-fs-binfmt_misc.mount
Unit proc-sys-fs-binfmt_misc.mount could not be found.
```

`nixops check` highlights this:
```
$ nixops --version
NixOps 1.7

$ nixops info -d mydeployment
[…]
Nix path: -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-20.03-small.tar.gz
[…]
$ nixops show-option -d mydeployment myserver systemd.services.systemd-binfmt.wants
[ "proc-sys-fs-binfmt_misc.mount" ]

$ nixops show-option -d mydeployment myserver systemd.additionalUpstreamSystemUnits
[ "systemd-timesyncd.service" "emergency.target" "emergency.service" ]

$ nixops show-option -d mydeployment myserver boot.binfmt.registrations
{ }

$ nixops check -d mydeployment
Machines state:
+----------+--------+-----+-----------+----------+----------------+----------------------------------------+-------+
| Name     | Exists | Up  | Reachable | Disks OK | Load avg.      | Units                                  | Notes |
+----------+--------+-----+-----------+----------+----------------+----------------------------------------+-------+
| myserver | Yes    | Yes | Yes       | N/A      | 0.00 0.00 0.00 | proc-sys-fs-binfmt_misc.mount [failed] |       |
+----------+--------+-----+-----------+----------+----------------+----------------------------------------+-------+
Non machines resources state:
+------+--------+
| Name | Exists |
+------+--------+
+------+--------+

```

**Expected behavior**
Units that are relied upon should be found.

**Additional context**
Commit eb862c48ddc288243c5447e8decc623b10ef165c seems to something to do with it.

**Notify maintainers**
@fpletz @flokli @andir 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.40, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
  - nixos/systemd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87687
