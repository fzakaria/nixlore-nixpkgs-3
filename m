From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] libxslt: Explicitly specify libxml prefix
Date: Mon, 22 Jan 2018 23:16:10 +0000
Message-ID: <34173.patch.6719bf5a743f@nixpkgs.nixlore.dev>
In-Reply-To: <34173@nixpkgs.nixlore.dev>
References: <34173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34173/commits/6719bf5a743f3e29e2e9e2520012146a22182a8b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise configure seems not to find xml2-config while cross-compiling.
---
 pkgs/development/libraries/libxslt/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
index 2f9130938734..62b68ff9ab81 100644
--- a/pkgs/development/libraries/libxslt/default.nix
+++ b/pkgs/development/libraries/libxslt/default.nix
@@ -41,7 +41,10 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ findXMLCatalogs ];
 
   # TODO move cryptoSupport as last flag, when upgrading libxslt
-  configureFlags = optional (!cryptoSupport) "--without-crypto" ++ [
+  configureFlags = []
+    ++ optional (buildPlatform != hostPlatform) "--with-libxml-prefix=${libxml2.dev}"
+    ++ optional (!cryptoSupport) "--without-crypto"
+    ++ [
     "--without-debug"
     "--without-mem-debug"
     "--without-debugger"
