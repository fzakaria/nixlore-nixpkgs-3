From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] libsemanage: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 02:22:46 +0000
Message-ID: <606748.patch.e64b8f1d032f@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748/commits/e64b8f1d032f0e4c140aa24d45c900a65088112a
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224022246.j4knNHH-2R0Ov-PvFhSbby5x15EL-v8B3h_yb--fUnE@z>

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
