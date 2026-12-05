From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/68] rPackages.ProbBreed: reduce log spam
Date: Sat, 05 Dec 2026 20:28:25 +0000
Message-ID: <598093.patch.7ed54c12f0ac@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/7ed54c12f0ac99af0975170f045ba29d72f1382b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202825.9TT9VvTyPZYo4YP4uxhllXs4jttq5LltvoKB6-5xeiQ@z>

---
 pkgs/development/r-modules/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4074dd560de4..53213965ff6e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2341,6 +2341,18 @@ let
       '';
     });
 
+    ProbBreed = old.ProbBreed.overrideAttrs (attrs: {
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
     RAppArmor = old.RAppArmor.overrideAttrs (attrs: {
       postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
         # ignore apparmor detection logic
