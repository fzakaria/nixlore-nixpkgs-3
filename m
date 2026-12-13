From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.CNAnorm: fix fortran compile error
Date: Sun, 13 Dec 2026 13:33:01 +0000
Message-ID: <601858.patch.fc1bab9c2273@nixpkgs.nixlore.dev>
In-Reply-To: <601858@nixpkgs.nixlore.dev>
References: <601858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601858/commits/fc1bab9c2273609c590dea41af0df9606f5c6637
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f992bde43a71..f908089af321 100644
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
