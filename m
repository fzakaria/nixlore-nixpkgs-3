From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.fuse: infinite recursion
Date: Mon, 06 Nov 2017 22:51:35 +0000
Message-ID: <31338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31338
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
~/src/nixpkgs $ nix-env --show-trace --file ~/src/nixpkgs --install --no-build-output --dry-run bup
(dry run; not doing anything)
installing ‘bup-0.29.1’
error: while evaluating the attribute ‘postInstall’ of the derivation ‘bup-0.29.1’ at /home/mdorman/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating anonymous function at /home/mdorman/src/nixpkgs/pkgs/tools/backup/bup/default.nix:45:58, called from undefined position:
while evaluating the attribute ‘buildInputs’ of the derivation ‘python2.7-fuse-0.2.1’ at /home/mdorman/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
infinite recursion encountered, at /nix/store/6lgqkk4cpcsi3bl2xnk5q0ylsn2vdmvj-nix-1.11.15/share/nix/corepkgs/derivation.nix:18:9
```

### Steps to reproduce

Try to rebuild `bup`.  @adisbladis, I'm pretty sure this is a consequence of your 286ca78bf7.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31338
