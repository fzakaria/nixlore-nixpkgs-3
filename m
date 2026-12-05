From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/68] rPackages.CNAnorm: fix fortran compile error
Date: Sat, 05 Dec 2026 20:29:21 +0000
Message-ID: <598093.patch.13d2fe50c92d@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/13d2fe50c92d21e5b0acfdd99ee593bd34977491
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202921.EacW-kr__dCUjkU5M7qvVTKBZdjZxF6hGhQAF60hzN8@z>

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 24142f1595fa..675764b5ebe1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2338,6 +2338,15 @@ let
       };
     });
 
+    CNAnorm = old.CNAnorm.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        R_MAKEVARS_SITE = pkgs.writeText "Makevars" ''
+          FFLAGS = -g -O2 -std=f95
+          FCFLAGS = -g -O2 -std=f95
+        '';
+      };
+    });
+
     ChIPXpress = old.ChIPXpress.override { hydraPlatforms = [ ]; };
 
     ChemmineOB = old.ChemmineOB.overrideAttrs (attrs: {
