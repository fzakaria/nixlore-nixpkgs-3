From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] semodule-utils: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 02:22:51 +0000
Message-ID: <606748.patch.b40f79b5fe28@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748/commits/b40f79b5fe28cedd8ec275fec6c8d1f49a8f82b8
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224022251.MeldJsNnFoAVdXoHm3uKZ--wW5FEVVb53LjVpg7u8AM@z>

---
 pkgs/by-name/se/semodule-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/semodule-utils/package.nix b/pkgs/by-name/se/semodule-utils/package.nix
index ad0eb8f40db8..c91552001995 100644
--- a/pkgs/by-name/se/semodule-utils/package.nix
+++ b/pkgs/by-name/se/semodule-utils/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "semodule-utils";
-  version = "3.11";
+  version = "3.12.1";
 
   inherit (libsepol) se_url;
 
   src = fetchurl {
-    url = "${finalAttrs.se_url}/${finalAttrs.version}/semodule-utils-${finalAttrs.version}.tar.gz";
-    hash = "sha256-DFdOFUE/9+1mDEXgEb7+JIu4nqonPbb1brKX1h3rLtY=";
+    url = "${finalAttrs.se_url}/v${finalAttrs.version}/semodule-utils-${finalAttrs.version}.tar.gz";
+    hash = "sha256-1wTSHzMINHt6gx76bL8+UP5XO8Ib82/7qd9ihqUWqAM=";
   };
 
   buildInputs = [ libsepol ];
