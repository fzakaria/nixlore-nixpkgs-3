From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/72] rPackages.mgcca: reduce log spam
Date: Sat, 05 Dec 2026 20:28:28 +0000
Message-ID: <598093.patch.2395f0df0116@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/2395f0df0116a09858f6fe1f91d0f8dcf93404a1
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202828.JR2TtQTo1-xyAnb-G9f1zI7CqTrEi4UcraLRez8egUI@z>

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 08458a0163c2..838433ee7893 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2830,6 +2830,13 @@ let
       };
     });
 
+    mgcca = old.mgcca.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        # needed to avoid "log limit exceeded" on Hydra
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -Wno-ignored-attributes";
+      };
+    });
+
     nanonext = old.nanonext.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         NIX_LDFLAGS = "-lnng -lmbedtls -lmbedx509 -lmbedcrypto";
