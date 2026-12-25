From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmidecode: enable strictDeps, structuredAttrs, use hash
Date: Fri, 25 Dec 2026 19:13:50 +0000
Message-ID: <607342.patch.17d347dffab0@nixpkgs.nixlore.dev>
In-Reply-To: <607342@nixpkgs.nixlore.dev>
References: <607342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607342/commits/17d347dffab0623de4d0b8b4ac63e4e2ff623ee1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmidecode/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dm/dmidecode/package.nix b/pkgs/by-name/dm/dmidecode/package.nix
index 81fae125c9df..b64b793cfd0f 100644
--- a/pkgs/by-name/dm/dmidecode/package.nix
+++ b/pkgs/by-name/dm/dmidecode/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://savannah/dmidecode/dmidecode-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-LDrtEshaHmqUENQG1eQXxFVGbcG8fIkni7Ms98rZHoo=";
+    hash = "sha256-LDrtEshaHmqUENQG1eQXxFVGbcG8fIkni7Ms98rZHoo=";
   };
 
   makeFlags = [
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.nongnu.org/dmidecode/";
     description = "Tool that reads information about your system's hardware from the BIOS according to the SMBIOS/DMI standard";
