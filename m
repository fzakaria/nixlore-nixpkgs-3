From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rtl: fix build
Date: Sun, 27 Dec 2026 14:20:38 +0000
Message-ID: <608069.patch.0d64ab551f76@nixpkgs.nixlore.dev>
In-Reply-To: <608069@nixpkgs.nixlore.dev>
References: <608069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608069/commits/0d64ab551f76bd351c5659bdcebb770fc22effb3
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/npm/cli/issues/9996
https://github.com/Ride-The-Lightning/RTL/pull/1891

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/rt/rtl/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtl/package.nix b/pkgs/by-name/rt/rtl/package.nix
index 16d276aedde6..53d79ee8970b 100644
--- a/pkgs/by-name/rt/rtl/package.nix
+++ b/pkgs/by-name/rt/rtl/package.nix
@@ -31,7 +31,11 @@ buildNpmPackage (finalAttrs: {
   # Match upstream's Docker image and its supported Node.js versions.
   nodejs = nodejs_24;
 
-  npmDepsHash = "sha256-r/EvaYf5mWMTJ5/MEBX2FmaNlt2pYLHyXPO1df0P2YE=";
+  # npm requests registry metadata for some locked packages because of conflicting overrides
+  # (https://github.com/npm/cli/issues/9996). Version 2 also caches that metadata.
+  # Remove once a release includes https://github.com/Ride-The-Lightning/RTL/pull/1891.
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-rcjF/Ch99YVR+sKGeqx/QCCV+uqgKKORxzAWkdqjB6Y=";
   # Some dependencies require Angular 21, while upstream still uses Angular 20.
   npmFlags = [ "--legacy-peer-deps" ];
   npmBuildScript = "buildfrontend";
