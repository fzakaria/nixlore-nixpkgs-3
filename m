From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/68] rPackages.rvtk: Point configure to vtk dir
Date: Sat, 05 Dec 2026 20:29:14 +0000
Message-ID: <598093.patch.4b6db30c06e5@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/4b6db30c06e5923e2aa1f89d9e4f72a6a7e9c8b1
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202914.SP7R-b6TvzHWggDkJq5KylNKJZK_ijUjaBW4QBZId1A@z>

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a05320b5a580..f992bde43a71 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3237,6 +3237,12 @@ let
       '';
     });
 
+    rvtk = old.rvtk.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        VTK_DIR = "${lib.getDev pkgs.vtk}";
+      };
+    });
+
     s2 = old.s2.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         S2_FORCE_BUNDLED_ABSEIL = "false";
