From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/68] rPackages.bayeslist: reduce log spam
Date: Sat, 05 Dec 2026 20:28:26 +0000
Message-ID: <598093.patch.d46ae6eb02bb@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/d46ae6eb02bb9946949b28f2de2654eca44c448f
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202826.sgsh9txYxD6KdpvEs5bjhWwutDMKhBvzv0GfXL5U4uM@z>

---
 pkgs/development/r-modules/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 53213965ff6e..a871d0ab0e00 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2617,6 +2617,18 @@ let
       ];
     });
 
+    bayeslist = old.bayeslist.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        # needed to avoid "log limit exceeded" on Hydra
+        NIX_CFLAGS_COMPILE =
+          attrs.env.NIX_CFLAGS_COMPILE or ""
+          + " -Wno-deprecated-declarations -Wno-nonnull -Wno-ignored-attributes";
+      };
+
+      # consumes a lot of resources in parallel
+      enableParallelBuilding = false;
+    });
+
     cisPath = old.cisPath.overrideAttrs (attrs: {
       hardeningDisable = [ "format" ];
     });
