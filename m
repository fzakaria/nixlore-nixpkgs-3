From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blowfish-tools: 3.12.0 -> 3.16.0
Date: Tue, 29 Dec 2026 00:36:54 +0000
Message-ID: <608748.patch.1abc8317992b@nixpkgs.nixlore.dev>
In-Reply-To: <608748@nixpkgs.nixlore.dev>
References: <608748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608748/commits/1abc8317992b576fb61d0fa3f819f16ca57be0d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blowfish-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blowfish-tools/package.nix b/pkgs/by-name/bl/blowfish-tools/package.nix
index 33b50290c0d5..0970c5d2dc7d 100644
--- a/pkgs/by-name/bl/blowfish-tools/package.nix
+++ b/pkgs/by-name/bl/blowfish-tools/package.nix
@@ -7,18 +7,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "blowfish-tools";
-  version = "3.12.0";
+  version = "3.16.0";
 
   src = fetchFromGitHub {
     owner = "nunocoracao";
     repo = "blowfish-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X5efEDgd1pcsak3WP6ivdE+TbGMsDYLTMUZSJP8kgEQ=";
+    hash = "sha256-q14ADE9iLI4ZjzVrS84o9Jm3odeabLiRnKWzIOAzeFs=";
   };
 
   dontNpmBuild = true;
 
-  npmDepsHash = "sha256-7n5/egOLV5hSNkNjvSnPsENYywXZIzKNSHoCvNevB+k=";
+  npmDepsHash = "sha256-jEke/wcyYkmTdFgjjL92c9NI+nXmRgBsg8hJ6+AILfc=";
 
   postFixup = ''
     wrapProgram $out/bin/blowfish-tools \
