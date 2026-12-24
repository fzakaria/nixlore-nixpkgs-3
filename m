From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] policycoreutils: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 02:22:48 +0000
Message-ID: <606748.patch.cf5b0a1440ae@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748/commits/cf5b0a1440aeb8c0c3a32cb663d88d89ffe53e6b
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224022248.OdEtswio2wUHdgLbfdE58pXIXt_GkZ7uLEJpMZQBv9s@z>

---
 pkgs/by-name/po/policycoreutils/package.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/po/policycoreutils/package.nix b/pkgs/by-name/po/policycoreutils/package.nix
index 092b0183bac7..ca20b45aa8b7 100644
--- a/pkgs/by-name/po/policycoreutils/package.nix
+++ b/pkgs/by-name/po/policycoreutils/package.nix
@@ -13,29 +13,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "policycoreutils";
-  version = "3.11";
+  version = "3.12.1";
   inherit (libsepol) se_url;
 
   src = fetchurl {
-    url = "${finalAttrs.se_url}/${finalAttrs.version}/policycoreutils-${finalAttrs.version}.tar.gz";
-    hash = "sha256-BU5B7AOXMaXua3l6jguNbjRu4dCpusLyUttIwj+aixs=";
+    url = "${finalAttrs.se_url}/v${finalAttrs.version}/policycoreutils-${finalAttrs.version}.tar.gz";
+    hash = "sha256-MBa8YClfInYXqwLmMeFjYZ56Wyrzji+FOHhrxxHFmCA=";
   };
 
-  patches = [
-    # https://nvd.nist.gov/vuln/detail/CVE-2026-19079
-    (fetchpatch {
-      name = "CVE-2026-19079.patch";
-      url = "https://github.com/SELinuxProject/selinux/commit/a556538c2d5d2583273e025b45c02651fef47679.patch";
-      stripLen = 1;
-      hash = "sha256-na/4xfW1R5VwvwHTUHXSs23pOD8Z/ClbBET+oxJe+uA=";
-    })
-  ];
-
   postPatch = ''
     # Fix install references
     substituteInPlace po/Makefile \
-       --replace /usr/bin/install install --replace /usr/share /share
-    substituteInPlace newrole/Makefile --replace /usr/share /share
+       --replace-fail /usr/bin/install install
   '';
 
   nativeBuildInputs = [
