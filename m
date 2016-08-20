From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin.libsecurity: fix for gnustep makefiles
Date: Sat, 20 Aug 2016 11:33:28 +0000
Message-ID: <17864.patch.0ec2ba9497c5@nixpkgs.nixlore.dev>
In-Reply-To: <17864@nixpkgs.nixlore.dev>
References: <17864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17864/commits/0ec2ba9497c53ff04474f94df168d7c8cad8faa4
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/libsecurity_generic/default.nix      | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_generic/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_generic/default.nix
index ccce7448e5db..ef449a7d415d 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_generic/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_generic/default.nix
@@ -29,7 +29,7 @@ name: version: sha256: args: let
         makeFlagsArray=(-j''$NIX_BUILD_CORES)
       '';
       buildInputs = [
-        pkgs.gnustep-make
+        pkgs.gnustep.make
         pkgs.darwin.apple_sdk.frameworks.AppKit
         pkgs.darwin.apple_sdk.frameworks.Foundation
         pkgs.darwin.cf-private
@@ -38,6 +38,7 @@ name: version: sha256: args: let
         "-f${makeFile}"
         "MAKEFILE_NAME=${makeFile}"
         "GNUSTEP_ABSOLUTE_INSTALL_PATHS=yes"
+        "GNUSTEP_MAKEFILES=${pkgs.gnustep.make}/share/GNUstep/Makefiles"
         "LIB_LINK_INSTALL_DIR=\$(out)/lib"
       ];
       installFlags = [
