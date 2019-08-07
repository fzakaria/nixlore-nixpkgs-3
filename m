From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: init at 1.15.2
Date: Wed, 07 Aug 2019 13:44:10 +0000
Message-ID: <65764.c519103139@nixpkgs.nixlore.dev>
In-Reply-To: <65764@nixpkgs.nixlore.dev>
References: <65764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65764#issuecomment-519103139
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seemed to work for me @Kiwi, let my know what happens

```diff
diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
index 189e68fe3fa..b34f238dffc 100644
--- a/pkgs/tools/security/bitwarden/default.nix
+++ b/pkgs/tools/security/bitwarden/default.nix
@@ -97,7 +97,7 @@ let
     unpackPhase = "dpkg-deb -x $src .";
 
     installPhase = ''
-      mkdir -p "$out"
+      mkdir -p "$out/bin"
       cp -R "opt" "$out"
       cp -R "usr/share" "$out/share"
       chmod -R g-w "$out"
@@ -105,12 +105,13 @@ let
       # Desktop file
       mkdir -p "$out/share/applications"
       cp "${desktopItem}/share/applications/"* "$out/share/applications"
-    '';
 
-    postFixup = ''
-      makeWrapper $out/opt/Bitwarden/bitwarden $out/bin/bitwarden \
-      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ stdenv.cc.cc libsecret udev ] }"
+      ln -s $out/opt/Bitwarden/bitwarden $out/bin/bitwarden
     '';
+
+    runtimeDependencies = [
+      udev.lib
+    ];
   };
 
 in if stdenv.isDarwin

```
