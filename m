From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-top: simplify installPhase
Date: Sun, 29 Jul 2018 20:01:19 +0000
Message-ID: <44209.patch.8717de96a9d0@nixpkgs.nixlore.dev>
In-Reply-To: <44209@nixpkgs.nixlore.dev>
References: <44209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44209/commits/8717de96a9d0441c28ce15063adb6f4821cdb3fd
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-top/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix-top/default.nix b/pkgs/tools/package-management/nix-top/default.nix
index 561c5a637772..a2cd0242839c 100644
--- a/pkgs/tools/package-management/nix-top/default.nix
+++ b/pkgs/tools/package-management/nix-top/default.nix
@@ -33,11 +33,10 @@ stdenv.mkDerivation rec {
   buildInputs = [
     ruby
   ];
-  
+
   installPhase = ''
-    mkdir -p $out/bin $out/libexec/nix-top
-    cp ./nix-top $out/bin/nix-top
-    chmod +x $out/bin/nix-top
+    mkdir -p $out/libexec/nix-top
+    install -D -m755 ./nix-top $out/bin/nix-top
     wrapProgram $out/bin/nix-top \
       --prefix PATH : "$out/libexec/nix-top:${additionalPath}"
   '' + stdenv.lib.optionalString stdenv.isDarwin ''
