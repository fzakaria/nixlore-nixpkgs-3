From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xlock missing after enabling xautolock
Date: Tue, 06 Aug 2019 09:33:26 +0000
Message-ID: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `services.xserver.xautolock.locker` default is `"${pkgs.xlockmore}/bin/xlock"`, but that's not installed by default.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `services.xserver.xautolock.enable = true;`
2. `sudo nixos-rebuild switch`

**Expected behavior**
At this point I should have a working xautolock installation.

**Actual behavior**
The screen goes black but doesn't lock after `services.xserver.xautolock.time`, presumably because of this:

```
$ xlock
The program ‘xlock’ is currently not installed. You can install it by typing:
  nix-env -iA nixos.xlockmore
```

**Additional context**

Some ways this could be fixed:

- Exit with an error if  `services.xserver.xautolock.locker` (or its default value) points to a non-existing path.
- Install xlockmore if `services.xserver.xautolock.locker` is not set.
- Make `services.xserver.xautolock.locker` mandatory and not defaulted.

**Metadata**
```
$ nix run nixpkgs.nix-info --command nix-info --markdown
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.61, NixOS, 19.03.173198.aeeb30a3b29 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173198.aeeb30a3b29"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
attribute:
  - services.xserver.xautolock.enable
  - services.xserver.xautolock.locker
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66187
