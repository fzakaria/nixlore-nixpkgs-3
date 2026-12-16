From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] apache-orc: enable structuredAttrs
Date: Wed, 16 Dec 2026 19:44:54 +0000
Message-ID: <603380.patch.714ec696c44d@nixpkgs.nixlore.dev>
In-Reply-To: <603380@nixpkgs.nixlore.dev>
References: <603380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603380/commits/714ec696c44d5c1322fb5de732e90f72a7bd97a0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-orc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
index 49a371020089..5c7dbbe252d9 100644
--- a/pkgs/by-name/ap/apache-orc/package.nix
+++ b/pkgs/by-name/ap/apache-orc/package.nix
@@ -89,6 +89,8 @@ stdenv.mkDerivation (finalAttrs: {
     ZSTD_HOME = zstd.dev;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/apache/orc/releases/tag/v${finalAttrs.version}";
     description = "Smallest, fastest columnar storage for Hadoop workloads";
