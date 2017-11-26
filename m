From: "Philipp Gesang" <phg@phi-gamma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: Install pkg-config definitions with -dev package
Date: Sun, 26 Nov 2017 08:58:03 +0000
Message-ID: <32064.patch.ffde4cefde32@nixpkgs.nixlore.dev>
In-Reply-To: <32064@nixpkgs.nixlore.dev>
References: <32064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32064/commits/ffde4cefde3255fcf67a39494775c7d28818579a
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a prerequisite to other packages finding sqlite to build
against.

Signed-off-by: Philipp Gesang <phg@phi-gamma.net>
---
 pkgs/development/libraries/sqlite/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 0625183fb7de..707a56184bfd 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -56,6 +56,11 @@ stdenv.mkDerivation {
     echo ""
   '';
 
+  postInstall =
+  ''
+    install -D -m 644 sqlite3.pc $outputDev/lib/pkgconfig/sqlite3.pc
+  '';
+
   meta = {
     homepage = http://www.sqlite.org/;
     description = "A self-contained, serverless, zero-configuration, transactional SQL database engine";
