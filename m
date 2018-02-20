From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc784.ghcWithHoogle doesn't build
Date: Tue, 20 Feb 2018 18:29:49 +0000
Message-ID: <35229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35229
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nixos-rebuilt switch fails with:

```
[root@nixos:/home/neo]# nixos-rebuild switch --show-trace
building Nix...
building the system configuration...
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘nixos-system-nixos-17.09.3023.c882c4dd55e’ at /nix/store/zrsprx7p3wnmwz7iix44c8qs52bj1rln-nixos-17.09.3023.c882c4dd55e/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘sources’ of the derivation ‘etc’ at /nix/store/zrsprx7p3wnmwz7iix44c8qs52bj1rln-nixos-17.09.3023.c882c4dd55e/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute ‘source’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:75:45, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `environment.etc.sddm.conf.source':
while evaluating the attribute ‘mergedValue’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:339:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:339:32, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:339:19:
while evaluating ‘check’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:177:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:340:10:
while evaluating the attribute ‘text’ of the derivation ‘sddm.conf’ at /nix/store/zrsprx7p3wnmwz7iix44c8qs52bj1rln-nixos-17.09.3023.c882c4dd55e/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘text’ of the derivation ‘xsession’ at /nix/store/zrsprx7p3wnmwz7iix44c8qs52bj1rln-nixos-17.09.3023.c882c4dd55e/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating ‘concatMapStrings’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/strings.nix:27:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/x11/display-managers/default.nix:160:11:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/x11/display-managers/default.nix:160:29, called from undefined position:
while evaluating the attribute ‘start’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/x11/desktop-managers/default.nix:73:13:
while evaluating the attribute ‘start’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/x11/desktop-managers/xfce.nix:66:9:
while evaluating the attribute ‘pkgs’ of the derivation ‘system-path’ at /nix/store/zrsprx7p3wnmwz7iix44c8qs52bj1rln-nixos-17.09.3023.c882c4dd55e/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘paths’ of the derivation ‘ghc-7.8.4-with-packages’ at /nix/store/zrsprx7p3wnmwz7iix44c8qs52bj1rln-nixos-17.09.3023.c882c4dd55e/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘buildPhase’ of the derivation ‘hoogle-local-0.1’ at /nix/store/zrsprx7p3wnmwz7iix44c8qs52bj1rln-nixos-17.09.3023.c882c4dd55e/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
attribute ‘doc’ missing, at /nix/store/zrsprx7p3wnmwz7iix44c8qs52bj1rln-nixos-17.09.3023.c882c4dd55e/nixos/pkgs/development/haskell-modules/hoogle.nix:45:10
```

### Steps to reproduce

Place in systemPackages:

    (haskell.packages.ghc784.ghcWithHoogle
      (haskellPackages: with haskellPackages; [

      ]))

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.81, NixOS, 17.09.3023.c882c4dd55e (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3023.c882c4dd55e, nixpkgs-unstable-18.03pre128510.c64639b54ca, nixos-unstable-18.03pre118631.66b63d2f5a"`
 - channels(neo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35229
