From: "kevroletin" <kevroletin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parity-ui fails to start
Date: Mon, 15 Oct 2018 20:16:09 +0000
Message-ID: <48483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48483
X-GitHub-Login: kevroletin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Attempt to run `parity-ui` on `nixos-18.09` fails with the error:
``` sh
parity-ui: error while loading shared libraries: libgtk-3.so.0: cannot open shared object file: No such file or directory
```
I've tried to add `gtk3` as a runtime dependency to a `parity-ui`derivation like this:
``` diff
diff --git a/pkgs/applications/altcoins/parity-ui/default.nix b/pkgs/applications/altcoins/parity-ui/default.nix
index ec2e571e..8c556cc1 100644
--- a/pkgs/applications/altcoins/parity-ui/default.nix
+++ b/pkgs/applications/altcoins/parity-ui/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, pkgs, fetchurl, makeWrapper, nodePackages }:
+{ stdenv, pkgs, fetchurl, makeWrapper, nodePackages, gtk3 }:
 
 let
 
@@ -29,7 +29,7 @@ in stdenv.mkDerivation rec {
     fixupPhase
 
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath "${uiEnv.libPath}:$out/share/parity-ui" \
+      --set-rpath "${uiEnv.libPath}:$out/share/parity-ui:${gtk3}/lib" \
       $out/share/parity-ui/parity-ui
 
     find $out/share/parity-ui -name "*.node" -exec patchelf --set-rpath "${uiEnv.libPath}:$out/share/parity-ui" {} \;
```
That time UI has rendered but I immediately got another error. "An error occured while fetching parity." in the gui and the other one in the console:
``` sh
TypeError: Cannot read property 'files' of undefined
    at /nix/store/zjdwcxf8b72amzzlvlraypj173amzchr-parity-ui-0.3.4/share/parity-ui/resources/app.asar/.build/electron.js:3593:26
    at <anonymous>
    at process._tickCallback (internal/process/next_tick.js:188:7)
```
### Steps to reproduce

Just install and run `parity-ui`

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.821.4dd9cd3f69e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(behemoth): `""`
 - channels(root): `"nixos-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48483
