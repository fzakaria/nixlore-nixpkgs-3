From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/68] rPackages.EcoEnsemble: reduce log spam
Date: Sat, 05 Dec 2026 20:28:23 +0000
Message-ID: <598093.patch.032e03dd4cd2@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/032e03dd4cd28186ba25823f701f3e1e760ba44a
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202823.OwZ4QtSVlzBBS_jXeSVPrN0X8Y-RMHQ27qpNnbFdmhg@z>

---
 pkgs/development/r-modules/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6b2387d80d5c..a153e1acd902 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2270,6 +2270,9 @@ let
           attrs.env.NIX_CFLAGS_COMPILE or ""
           + " -Wno-deprecated-declarations -Wno-nonnull -Wno-ignored-attributes";
       };
+
+      # consumes a lot of resources in parallel
+      enableParallelBuilding = false;
     });
 
     FLAMES = old.FLAMES.overrideAttrs (attrs: {
