From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/72] rPackages.EcoEnsemble: reduce log spam
Date: Sat, 05 Dec 2026 20:28:22 +0000
Message-ID: <598093.patch.102ddec08357@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/102ddec083570fce413f4b2e41d4878cb715394f
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202822.OxjHJsqAis84nQt_t2SZpqExFJ1jIre_A7Ewp_doiuU@z>

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c4d8e4faa49c..6b2387d80d5c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2263,6 +2263,15 @@ let
       };
     });
 
+    EcoEnsemble = old.EcoEnsemble.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        # needed to avoid "log limit exceeded" on Hydra
+        NIX_CFLAGS_COMPILE =
+          attrs.env.NIX_CFLAGS_COMPILE or ""
+          + " -Wno-deprecated-declarations -Wno-nonnull -Wno-ignored-attributes";
+      };
+    });
+
     FLAMES = old.FLAMES.overrideAttrs (attrs: {
       patches = [ ./patches/FLAMES.patch ];
     });
