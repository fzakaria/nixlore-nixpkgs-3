From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] foomatic-db-engine: 0-unstable-2026-12-30 -> 0-unstable-2027-01-01
Date: Thu, 31 Dec 2026 11:09:27 +0000
Message-ID: <609782.patch.e2406928b54b@nixpkgs.nixlore.dev>
In-Reply-To: <609782@nixpkgs.nixlore.dev>
References: <609782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609782/commits/e2406928b54b054dc8ebcf6701306733f1bb7a4d
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brings two fixes:

* foomatic-configure: use list-form system() for CUPS lpadmin/lpoptions commands
  https://github.com/OpenPrinting/foomatic-db-engine/pull/21
  https://github.com/OpenPrinting/foomatic-db-engine/commit/9252ecdf2517a01aec2825ff81f68bdbee8c24ae

* DB.pm: bound quote-continuation loops in ppdfromvartoperl/ppdvarsetdefaults
  https://github.com/OpenPrinting/foomatic-db-engine/pull/22
  https://github.com/OpenPrinting/foomatic-db-engine/commit/259528ec631a97c09ad270b1ff44aeb56178ec0d
---
 pkgs/by-name/fo/foomatic-db-engine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db-engine/package.nix b/pkgs/by-name/fo/foomatic-db-engine/package.nix
index 4aa72e2bfc7e..85fca02d7a43 100644
--- a/pkgs/by-name/fo/foomatic-db-engine/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-engine/package.nix
@@ -18,15 +18,15 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "foomatic-db-engine";
-  version = "0-unstable-2026-12-30";
+  version = "0-unstable-2027-01-01";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
     # but it gets deleted quickly and would provoke 404 errors
     owner = "OpenPrinting";
     repo = "foomatic-db-engine";
-    rev = "99bbd904b49f89afa9a4d70f9b1bdd50e8ef708d";
-    hash = "sha256-S0hO48CmEn20sRSPPptergpMPmX11ztyLvSsZwb9LP4=";
+    rev = "259528ec631a97c09ad270b1ff44aeb56178ec0d";
+    hash = "sha256-lb2YRlQ7siG80klUbav5P00dNZdbFrU3G/3hNiXLF18=";
   };
 
   outputs = [ "out" ];
