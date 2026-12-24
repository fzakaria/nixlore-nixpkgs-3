From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] libsemanage: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 03:41:37 +0000
Message-ID: <606769.patch.f562ea576f77@nixpkgs.nixlore.dev>
In-Reply-To: <606769@nixpkgs.nixlore.dev>
References: <606769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606769/commits/f562ea576f770731d46c19d40fed327d7f3c74e6
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e64b8f1d032f0e4c140aa24d45c900a65088112a)
---
 pkgs/by-name/li/libsemanage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsemanage/package.nix b/pkgs/by-name/li/libsemanage/package.nix
index d37f651c1a29..c81a3cdcdb85 100644
--- a/pkgs/by-name/li/libsemanage/package.nix
+++ b/pkgs/by-name/li/libsemanage/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsemanage";
-  version = "3.11";
+  version = "3.12.1";
   inherit (libsepol) se_url;
 
   src = fetchurl {
-    url = "${finalAttrs.se_url}/${finalAttrs.version}/libsemanage-${finalAttrs.version}.tar.gz";
-    hash = "sha256-52FgKGu/sIIWAsbAwyIOvPNmrTJG07nQoPvvzTXoYEM=";
+    url = "${finalAttrs.se_url}/v${finalAttrs.version}/libsemanage-${finalAttrs.version}.tar.gz";
+    hash = "sha256-+k6lAfpWSQxncXmX3+Bq5RhKX5hBqFz0aw3qHRmtmok=";
   };
 
   outputs = [
