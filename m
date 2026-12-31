From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] foomatic-db-engine: 0-unstable-2026-04-13 -> 0-unstable-2026-12-30
Date: Thu, 31 Dec 2026 11:09:26 +0000
Message-ID: <609782.patch.231183f98f33@nixpkgs.nixlore.dev>
In-Reply-To: <609782@nixpkgs.nixlore.dev>
References: <609782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609782/commits/231183f98f33824aa9c582d5d80643c5251b812e
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231110926.DTjkS-5g1_N4RXBxY-GEVapFAhuY5_Eb5k6ETfpLikk@z>

Brings three fixes:

* Treat margins as relative unless <absolute /> is given
  https://github.com/OpenPrinting/foomatic-db-engine/pull/18
  https://github.com/OpenPrinting/foomatic-db-engine/commit/b5e860c635643a199bfa31ac9b73f5ab41683462

* Honor <model> and unprefixed <printer> in constraints
  https://github.com/OpenPrinting/foomatic-db-engine/pull/19
  https://github.com/OpenPrinting/foomatic-db-engine/commit/bc622a4902cab80e0ee309015413888428ca310c

* Add *DefaultResolution if there is only one resolution
  https://github.com/OpenPrinting/foomatic-db-engine/pull/20
  https://github.com/OpenPrinting/foomatic-db-engine/commit/99bbd904b49f89afa9a4d70f9b1bdd50e8ef708d
---
 pkgs/by-name/fo/foomatic-db-engine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db-engine/package.nix b/pkgs/by-name/fo/foomatic-db-engine/package.nix
index f2868e5431a1..4aa72e2bfc7e 100644
--- a/pkgs/by-name/fo/foomatic-db-engine/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-engine/package.nix
@@ -18,15 +18,15 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "foomatic-db-engine";
-  version = "0-unstable-2026-04-13";
+  version = "0-unstable-2026-12-30";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
     # but it gets deleted quickly and would provoke 404 errors
     owner = "OpenPrinting";
     repo = "foomatic-db-engine";
-    rev = "e4e7b9cd28ba160428f82bc5234559d1f50e5c42";
-    hash = "sha256-wpGFGr2H2adN4AVrYBNc+f4nE9x7OtzAxF5PkzmieXc=";
+    rev = "99bbd904b49f89afa9a4d70f9b1bdd50e8ef708d";
+    hash = "sha256-S0hO48CmEn20sRSPPptergpMPmX11ztyLvSsZwb9LP4=";
   };
 
   outputs = [ "out" ];
