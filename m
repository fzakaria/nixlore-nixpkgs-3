From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-daemon sets /tmp 775 and tempfilesd ignores second entry which should revert to 777
Date: Sun, 19 Apr 2020 11:57:06 +0000
Message-ID: <85552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85552
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
[nix-daemon.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/nix-daemon.nix#L505) sets `/tmp` to `775 root root`

That is written into `/etc/tmpfiles.d/nixos.conf`

`systemd-tmpfiles` ignores duplicate entries and warns when doing 
`sudo nixos-rebuild test` with the message
```
[/etc/tmpfiles.d/tmp.conf:11] Duplicate line for path "/tmp", ignoring.
```

**To Reproduce**
Steps to reproduce the behavior:
1. Have untouched config option `systemd.tmpfiles.rules`
2. Run `sudo nixos-rebuild test`
3. Read warning from `systemd-tmpfiles`
4. See `/tmp` owned by root and not writeable by unpriviledged users

**Expected behavior**
/tmp should be writeable by unpriviledged users

**Notify maintainers**
@avnik 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.4, NixOS, 20.09.git.a2d9f584333M (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/home/alab/ws/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: systemd.tmpfiles.rules
# a list of nixos modules affected by the problem
module: nixos/modules/services/misc/nix-daemon.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85552
