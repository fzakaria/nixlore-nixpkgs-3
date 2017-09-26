From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epsxe: fix install, 32-bit executable uses mixed case
Date: Tue, 26 Sep 2017 19:22:31 +0000
Message-ID: <29816.patch.c3e6e9b7656f@nixpkgs.nixlore.dev>
In-Reply-To: <29816@nixpkgs.nixlore.dev>
References: <29816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29816/commits/c3e6e9b7656f9a77b5ad7015732f848dfba80b2d
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/epsxe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/epsxe/default.nix b/pkgs/misc/emulators/epsxe/default.nix
index 1d49dee55896..e367d6a14984 100644
--- a/pkgs/misc/emulators/epsxe/default.nix
+++ b/pkgs/misc/emulators/epsxe/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   dontStrip = true;
 
   installPhase = ''
-    install -D epsxe${optionalString stdenv.is64bit "_x64"} $out/bin/epsxe
+    install -D ${if stdenv.is64bit then "epsxe_x64" else "ePSXe"} $out/bin/epsxe
     patchelf \
       --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
       --set-rpath ${makeLibraryPath buildInputs} \
