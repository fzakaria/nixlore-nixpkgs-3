From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoprism: 261029-963b58c50 -> 261223-0b3d1d45a
Date: Thu, 24 Dec 2026 18:15:39 +0000
Message-ID: <606989.patch.7d151a915c56@nixpkgs.nixlore.dev>
In-Reply-To: <606989@nixpkgs.nixlore.dev>
References: <606989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606989/commits/7d151a915c5624b46d8ff503aaf98e6db532795f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoprism/backend.nix  | 2 +-
 pkgs/by-name/ph/photoprism/frontend.nix | 2 +-
 pkgs/by-name/ph/photoprism/package.nix  | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index f43be86a9de4..94770064c4e3 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -51,7 +51,7 @@ buildGo127Module {
     substituteInPlace internal/commands/passwd.go --replace-fail '/bin/stty' "${coreutils}/bin/stty"
   '';
 
-  vendorHash = "sha256-w7QJKGyxVQZZ3xlz9yqS495oYIokR9qiUCgZu/VxXl0=";
+  vendorHash = "sha256-FaT8YbuL0vOdZBmpYwEcSpFvReqCWBSAPHbBWtZPCwM=";
 
   subPackages = [ "cmd/photoprism" ];
 
diff --git a/pkgs/by-name/ph/photoprism/frontend.nix b/pkgs/by-name/ph/photoprism/frontend.nix
index f9460ca66d5f..837965502c62 100644
--- a/pkgs/by-name/ph/photoprism/frontend.nix
+++ b/pkgs/by-name/ph/photoprism/frontend.nix
@@ -12,7 +12,7 @@ buildNpmPackage {
 
   __structuredAttrs = true;
 
-  npmDepsHash = "sha256-/n0AE1yj+T01lu7SDKJcVlExjlF28jHOlH1P0q8xoQA=";
+  npmDepsHash = "sha256-jZOmd+57sLhh+vUdzI/tM1qbdpU2eMkzYqQEvYXRBxw=";
 
   npmWorkspace = "frontend";
 
diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index ddae37efb618..3c1a664bff4b 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -19,14 +19,14 @@
 }:
 
 let
-  version = "261029-963b58c50";
+  version = "261223-0b3d1d45a";
   pname = "photoprism";
 
   src = fetchFromGitHub {
     owner = "photoprism";
     repo = "photoprism";
     tag = version;
-    hash = "sha256-lbxqJWtFRmMZdGVSCx96aQB34ocsJd9Z4mDkaNRJVe4=";
+    hash = "sha256-hCajsbZ2dSDQoq/B7UMvsUCCkB+FurAfCdVqKsKEg5U=";
   };
 
   backend = callPackage ./backend.nix { inherit src version; };
