From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "patch-nupkgs: revert patchelf to fix elf corruption"
Date: Sat, 02 Jan 2027 09:00:10 +0000
Message-ID: <610492.patch.0b84843ef4d0@nixpkgs.nixlore.dev>
In-Reply-To: <610492@nixpkgs.nixlore.dev>
References: <610492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610492/commits/0b84843ef4d04db1d8086ad2a9191775c56f8686
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/patch-nupkgs.nix         | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
index ca830830b495..c09435cde540 100644
--- a/pkgs/development/compilers/dotnet/patch-nupkgs.nix
+++ b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
@@ -10,7 +10,6 @@
   lttng-ust_2_12,
   patchelf,
   writeShellScriptBin,
-  fetchurl,
 }:
 
 let
@@ -27,18 +26,6 @@ let
     ++ lib.optional stdenv.hostPlatform.isLinux lttng-ust_2_12
   );
 
-  patchelf' = (
-    patchelf.overrideAttrs (
-      finalAttrs: _: {
-        version = "0.15.2";
-        src = fetchurl {
-          url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
-          hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
-        };
-      }
-    )
-  );
-
 in
 writeShellScriptBin "patch-nupkgs" (
   ''
@@ -71,19 +58,19 @@ writeShellScriptBin "patch-nupkgs" (
           cp --reflink=auto "$p" "$tmp" || continue
           echo "Patchelfing $p as $tmp"
 
-          ${patchelf'}/bin/patchelf \
+          ${patchelf}/bin/patchelf \
             --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
             "$tmp"
 
           # This makes sure that if the binary requires some specific runtime dependencies, it can find it.
           # This fixes dotnet-built binaries like crossgen2
-          ${patchelf'}/bin/patchelf \
+          ${patchelf}/bin/patchelf \
             --add-needed libicui18n.so \
             --add-needed libicuuc.so \
             --add-needed libz.so \
             --add-needed libssl.so \
             "$tmp"
-          ${patchelf'}/bin/patchelf \
+          ${patchelf}/bin/patchelf \
             --add-rpath "${binaryRPath}" \
             "$tmp"
 
