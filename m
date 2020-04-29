From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Octave 5.2.0 fails to build after latest update of dependencies: relink 'libinterp/liboctinterp.la' with the above command before installing it
Date: Wed, 29 Apr 2020 03:22:27 +0000
Message-ID: <86284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86284
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Yesterday, I ran `nixos-rebuild switch --upgrade` and Octave 5.2.0 failed to build successfully due to the error:

```libtool:   error(B: error: relink 'libinterp/liboctinterp.la' with the above command before installing it(B```

more complete log is here: https://gist.github.com/fusion809/5181370860806a8675b0caafe3ec87bc. GNU Octave 5.2.0 was already installed, however, this was just a new dependencies rebuild. 

**To Reproduce**
Steps to reproduce the behaviour:
1. On a NixOS system similar to mine (perhaps on other NixOS systems too; my configs are here https://github.com/fusion809/NixOS-configs/tree/20.09-pre) run `nixos-rebuild switch --upgrade`.
2. Then lo and behold the error.

**Expected behaviour**
For GNU Octave 5.2.0 to build successfully. 

**Notify maintainers**
@7c6f434c 

**Metadata**
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.09pre222973.7c399a4ee08 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(fusion809): `"nixos-20.09pre222973.7c399a4ee08, nixos-unstable"`
 - channels(root): `"nixos-20.09pre222973.7c399a4ee08"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86284
