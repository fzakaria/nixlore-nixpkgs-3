From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/68] rPackages.MosaiClusteR: fix build
Date: Sat, 05 Dec 2026 20:28:59 +0000
Message-ID: <598093.patch.e0cee9e014cb@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/e0cee9e014cb01e1ac3f2f28b968791b31847bce
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202859.kRcp-we4IXh--acYztxDRsY1GHQc_7yOtunsXO7hdRE@z>

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f7eb8943e899..0c89dfd933f0 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2417,6 +2417,12 @@ let
       };
     });
 
+    MosaiClusteR = old.MosaiClusteR.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     NGCHM = old.NGCHM.overrideAttrs (attrs: {
       postPatch = ''
         substituteInPlace "inst/base.config/conf.d/01-server-protocol-scl.R" \
