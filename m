From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update SQLite
Date: Sat, 13 Jun 2015 10:56:25 +0000
Message-ID: <8319.patch.07ff139232ee@nixpkgs.nixlore.dev>
In-Reply-To: <8319@nixpkgs.nixlore.dev>
References: <8319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8319/commits/07ff139232ee9a8fb7d0651dd904ac1687f47a75
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1a407e931118d1ac44b4f0f52a40241e3f7a5890)
---
 pkgs/development/libraries/sqlite/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index d161fab31b62..ee8aec79af15 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -3,11 +3,11 @@
 assert interactive -> readline != null && ncurses != null;
 
 stdenv.mkDerivation {
-  name = "sqlite-3.8.9";
+  name = "sqlite-3.8.10.1";
 
   src = fetchurl {
-    url = "http://sqlite.org/2015/sqlite-autoconf-3080900.tar.gz";
-    sha1 = "p6vwiqalhk7ybcx5p8n322vhd3idww6v";
+    url = "http://sqlite.org/2015/sqlite-autoconf-3081001.tar.gz";
+    sha1 = "86bfed5752783fb24c051f3efac5972ce11023f0";
   };
 
   buildInputs = lib.optionals interactive [ readline ncurses ];
