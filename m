From: "Sebastien Lavoie" <sebastien.lavoie@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phantomjs2: Fix compilation when using clang60
Date: Wed, 04 Dec 2019 12:43:30 +0000
Message-ID: <74979.patch.50915af13808@nixpkgs.nixlore.dev>
In-Reply-To: <74979@nixpkgs.nixlore.dev>
References: <74979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74979/commits/50915af13808bf62a62c80eeefd7bb9f2ed2e001
X-GitHub-Login: lavoiesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/phantomjs2/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/phantomjs2/default.nix b/pkgs/development/tools/phantomjs2/default.nix
index 29b8d4d5ae1e..f50e7670b463 100644
--- a/pkgs/development/tools/phantomjs2/default.nix
+++ b/pkgs/development/tools/phantomjs2/default.nix
@@ -69,6 +69,10 @@ in stdenv.mkDerivation rec {
       --replace "QT_MINOR_VERSION, 5" "QT_MINOR_VERSION, 9"
   '';
 
+  # Avoids error in webpage.cpp:80:89:
+  # invalid suffix on literal; C++11 requires a space between litend identifier
+  NIX_CFLAGS_COMPILE = "-Wno-reserved-user-defined-literal";
+
   __impureHostDeps = stdenv.lib.optional stdenv.isDarwin "/usr/lib/libicucore.dylib";
 
   enableParallelBuilding = true;
