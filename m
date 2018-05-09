From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XQuartz fails to build
Date: Wed, 09 May 2018 02:03:56 +0000
Message-ID: <40196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40196
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

mesa-noglu, which doesn't support darwin, is a dependency for xorg-server, which is in turn a dependency for xquartz (which only makes sense for darwin AFAIK), breaking the build.

### Steps to reproduce

```
 nix-env --show-trace -iA nixpkgs.xquartz
```

should result in:

```
installing 'xquartz'
error: while evaluating the attribute 'installPhase' of the derivation 'xquartz' at /nix/store/np9vzblwz58gprh62rl0mi6166gb04sf-nixpkgs-18.09pre139198.9d0b6b9dfc9/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'configureFlags' of the derivation 'xinit-1.4.0' at /nix/store/np9vzblwz58gprh62rl0mi6166gb04sf-nixpkgs-18.09pre139198.9d0b6b9dfc9/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'postInstall' of the derivation 'xorg-server-1.18.4' at /nix/store/np9vzblwz58gprh62rl0mi6166gb04sf-nixpkgs-18.09pre139198.9d0b6b9dfc9/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'xorg-server-1.18.4' at /nix/store/np9vzblwz58gprh62rl0mi6166gb04sf-nixpkgs-18.09pre139198.9d0b6b9dfc9/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute 'handled' at /nix/store/np9vzblwz58gprh62rl0mi6166gb04sf-nixpkgs-18.09pre139198.9d0b6b9dfc9/nixpkgs/pkgs/stdenv/generic/check-meta.nix:213:7:
while evaluating 'handleEvalIssue' at /nix/store/np9vzblwz58gprh62rl0mi6166gb04sf-nixpkgs-18.09pre139198.9d0b6b9dfc9/nixpkgs/pkgs/stdenv/generic/check-meta.nix:128:28, called from /nix/store/np9vzblwz58gprh62rl0mi6166gb04sf-nixpkgs-18.09pre139198.9d0b6b9dfc9/nixpkgs/pkgs/stdenv/generic/check-meta.nix:214:14:
Package ‘mesa-noglu-17.3.8’ in /nix/store/np9vzblwz58gprh62rl0mi6166gb04sf-nixpkgs-18.09pre139198.9d0b6b9dfc9/nixpkgs/pkgs/development/libraries/mesa/default.nix:266 is not supported on ‘x86_64-apple-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(delta): `"darwin"`
 - channels(root): `"nixpkgs-18.09pre139198.9d0b6b9dfc9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40196
