From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/72] rPackages.GSEAlens: fix build
Date: Sat, 05 Dec 2026 20:28:58 +0000
Message-ID: <598093.patch.5eb87fe2eb96@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/5eb87fe2eb9640e1aaf720cd8924bde58498432f
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202858.7iNZl_I3LszPWA6ublxLKm00y0z99WVAmOqQQ2w6Fn8@z>

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index dfd787ef3f8a..f7eb8943e899 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2389,6 +2389,12 @@ let
       enableParallelBuilding = false;
     });
 
+    GSEAlens = old.GSEAlens.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     HilbertVis = old.HilbertVis.overrideAttrs (attrs: {
       hardeningDisable = [ "format" ];
     });
