From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs error (infinite recursion) with libressl override
Date: Tue, 15 Aug 2017 17:25:26 +0000
Message-ID: <28302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28302
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to use LibreSSL with my NixOS system, but get an infinite recursion error when I try to `nixos-rebuild` with the override in place.

### Steps to reproduce
With the following added to my `configuration.nix`:
```
nixpkgs.config = {
    packageOverrides = pkgs: rec {
        openssl = pkgs.libressl;        # override the default openssl implementation with libressl.
        ...
```
I observe this:
```
# nixos-rebuild dry-build --show-trace
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at /etc/nixos/pkgs_me_2/nixpkgs/nixos/modules/system/activation/top-level.nix:252:5:
while evaluating ‘foldr’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:34:20, called from /etc/nixos/pkgs_me_2/nixpkgs/nixos/modules/system/activation/top-level.nix:132:12:
while evaluating ‘fold'’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:37:15, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:41:8:
while evaluating ‘showWarnings’ at /etc/nixos/pkgs_me_2/nixpkgs/nixos/modules/system/activation/top-level.nix:98:18, called from /etc/nixos/pkgs_me_2/nixpkgs/nixos/modules/system/activation/top-level.nix:105:16:
while evaluating ‘foldr’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:34:20, called from /etc/nixos/pkgs_me_2/nixpkgs/nixos/modules/system/activation/top-level.nix:98:23:
while evaluating ‘fold'’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:37:15, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:41:8:
while evaluating the attribute ‘warnings’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:73:45, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:310:9:
while evaluating the option `warnings':
while evaluating the attribute ‘isDefined’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:342:5:
while evaluating ‘filterOverrides’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:417:21, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:326:18:
while evaluating ‘concatMap’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:102:18, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:423:8:
while evaluating ‘concatMap’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:102:18, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:321:17:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:321:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:384:25, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:322:62:
while evaluating the attribute ‘value’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:214:48:
while evaluating the attribute ‘config.warnings’ at /etc/nixos/pkgs_me_2/nixpkgs/nixos/modules/system/boot/systemd.nix:714:5:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:224:10, called from undefined position:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/nixos/modules/system/boot/systemd.nix:714:51, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:224:16:
while evaluating ‘optional’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:198:20, called from /etc/nixos/pkgs_me_2/nixpkgs/nixos/modules/system/boot/systemd.nix:715:7:
while evaluating the attribute ‘serviceConfig.Type’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:73:45, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:310:9:
while evaluating the option `systemd.services.alsa-store.serviceConfig':
while evaluating the attribute ‘mergedValue’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:337:5:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:337:32, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:337:19:
while evaluating ‘merge’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/types.nix:203:20, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:340:8:
while evaluating ‘mapAttrs’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:198:17, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/types.nix:204:9:
while evaluating ‘filterAttrs’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:115:23, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/types.nix:204:35:
while evaluating ‘concatMap’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:102:18, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/lib/types.nix:204:51, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:116:62:
while evaluating the attribute ‘ExecStop’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:334:7:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/lib/types.nix:204:86, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/attrsets.nix:334:15:
while evaluating the attribute ‘optionalValue’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:344:5:
while evaluating ‘filterOverrides’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:417:21, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:326:18:
while evaluating ‘concatMap’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:102:18, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:423:8:
while evaluating ‘concatMap’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/lists.nix:102:18, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:321:17:
while evaluating anonymous function at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:321:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:384:25, called from /etc/nixos/pkgs_me_2/nixpkgs/lib/modules.nix:322:62:
while evaluating the attribute ‘value’ at /etc/nixos/pkgs_me_2/nixpkgs/lib/types.nix:209:55:
while evaluating the attribute ‘ExecStop’ at /etc/nixos/pkgs_me_2/nixpkgs/nixos/modules/services/audio/alsa.nix:106:11:
while evaluating the attribute ‘src’ of the derivation ‘alsa-utils-1.1.4’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:85:11:
while evaluating the attribute ‘buildInputs’ of the derivation ‘alsa-utils-1.1.4.tar.bz2’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:85:11:
while evaluating the attribute ‘propagatedBuildInputs’ of the derivation ‘curl-7.55.0’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:85:11:
while evaluating the attribute ‘buildInputs’ of the derivation ‘nghttp2-1.20.0’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:85:11:
while evaluating the attribute ‘src’ of the derivation ‘libressl-2.5.5’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:85:11:
while evaluating the attribute ‘buildInputs’ of the derivation ‘libressl-2.5.5.tar.gz’ at /etc/nixos/pkgs_me_2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:85:11:
infinite recursion encountered, at undefined position
```
Does anyone else see this? This override has been working for me for a long time, but I recently updated my nixpkgs after a while and see this error.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`17.09.git.3cc4682 (Hummingbird)`

* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.13`

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"17.09.git.3cc46829c7M"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
`build-use-sandbox = true`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28302
