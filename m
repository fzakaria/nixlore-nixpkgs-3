From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] bifrost: 2.8.0 -> 2.9.2
Date: Fri, 25 Dec 2026 16:22:11 +0000
Message-ID: <607281.patch.f72f89c30b7c@nixpkgs.nixlore.dev>
In-Reply-To: <607281@nixpkgs.nixlore.dev>
References: <607281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607281/commits/f72f89c30b7c0ccb8c7730d3bd354e968d99dbdc
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi-Bolt (Claude Opus 5.5)
---
 pkgs/by-name/bi/bifrost/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bifrost/package.nix b/pkgs/by-name/bi/bifrost/package.nix
index 51deeb127153..5ec2c13f35fa 100644
--- a/pkgs/by-name/bi/bifrost/package.nix
+++ b/pkgs/by-name/bi/bifrost/package.nix
@@ -8,13 +8,13 @@
 }:
 
 let
-  version = "2.8.0";
+  version = "2.9.2";
 
   src = fetchFromGitHub {
     owner = "maximhq";
     repo = "bifrost";
     tag = "transports/v${version}";
-    hash = "sha256-Gse5xgnkLjdq6Vsrl3bkEOmRDS3ud9JpqVRnkk+NDDU=";
+    hash = "sha256-Z9rw68VcCFmqmyG9ibBB/KMTEaTtu0vIMSiVnbKhhUI=";
   };
 
   ui = buildNpmPackage {
@@ -22,7 +22,7 @@ let
     inherit version src;
     sourceRoot = "${src.name}/ui";
 
-    npmDepsHash = "sha256-JtaSXBfz7toZ8gF9Jjq5iveV/b5obQNhA9VvjyvDky0=";
+    npmDepsHash = "sha256-dchF87p7YyNYNWuqb1E/fyVdjQy3q8Glj60UctcXKY4=";
 
     # The default `build` script also copies its output into the Go tree, which
     # lies outside this source root; `build-enterprise` only runs the build.
@@ -44,7 +44,7 @@ buildGo127Module (finalAttrs: {
 
   modRoot = "transports";
   subPackages = [ "bifrost-http" ];
-  vendorHash = "sha256-R14F3EEz1YMZy/DEH/oQIFsM9HTKyixCBmtPDwA3FWM=";
+  vendorHash = "sha256-zBXEX5Eo8LdmHGG9oyMvmCjcfh2/JpSuydsSSavZe0I=";
 
   doCheck = false;
 
