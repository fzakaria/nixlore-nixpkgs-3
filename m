From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nss: use --replace-fail
Date: Sat, 26 Dec 2026 22:13:31 +0000
Message-ID: <607792.patch.ac157ea7ba58@nixpkgs.nixlore.dev>
In-Reply-To: <607792@nixpkgs.nixlore.dev>
References: <607792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607792/commits/ac157ea7ba5863450c6f0211a9eefe104bfed101
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/generic.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index 30b417d1c5ec..02841e5ee13a 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -74,17 +74,17 @@ stdenv.mkDerivation rec {
     patchShebangs .
 
     for f in coreconf/config.gypi build.sh; do
-      substituteInPlace "$f" --replace "/usr/bin/env" "${buildPackages.coreutils}/bin/env"
+      substituteInPlace "$f" --replace-fail "/usr/bin/env" "${buildPackages.coreutils}/bin/env"
     done
 
-    substituteInPlace coreconf/config.gypi --replace "/usr/bin/grep" "${buildPackages.coreutils}/bin/env grep"
+    substituteInPlace coreconf/config.gypi --replace-fail "/usr/bin/grep" "${buildPackages.coreutils}/bin/env grep"
   ''
   + lib.optionalString (lib.versionAtLeast version "3.129") ''
-    substituteInPlace build.sh --replace "\$obj_dir/lib/pkgconfig/nspr.pc" "${nspr.dev}/lib/pkgconfig/nspr.pc"
+    substituteInPlace build.sh --replace-fail "\$obj_dir/lib/pkgconfig/nspr.pc" "${nspr.dev}/lib/pkgconfig/nspr.pc"
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace coreconf/Darwin.mk --replace '@executable_path/$(notdir $@)' "$out/lib/\$(notdir \$@)"
-    substituteInPlace coreconf/config.gypi --replace "'DYLIB_INSTALL_NAME_BASE': '@executable_path'" "'DYLIB_INSTALL_NAME_BASE': '$out/lib'"
+    substituteInPlace coreconf/Darwin.mk --replace-fail '@executable_path/$(notdir $@)' "$out/lib/\$(notdir \$@)"
+    substituteInPlace coreconf/config.gypi --replace-fail "'DYLIB_INSTALL_NAME_BASE': '@executable_path'" "'DYLIB_INSTALL_NAME_BASE': '$out/lib'"
   '';
 
   outputs = [
