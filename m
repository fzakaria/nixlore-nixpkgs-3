From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rtl: fix build
Date: Sun, 27 Dec 2026 14:20:38 +0000
Message-ID: <608069.patch.23aac9562fcb@nixpkgs.nixlore.dev>
In-Reply-To: <608069@nixpkgs.nixlore.dev>
References: <608069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608069/commits/23aac9562fcbf15dda8abf9e3191896eb33043d9
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227142038.XzNavrlmAH3qI8w4oRW7X1ixQvz3nUqd5KewS0c8bi0@z>

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/rt/rtl/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtl/package.nix b/pkgs/by-name/rt/rtl/package.nix
index 16d276aedde6..14820ab3f45d 100644
--- a/pkgs/by-name/rt/rtl/package.nix
+++ b/pkgs/by-name/rt/rtl/package.nix
@@ -31,7 +31,8 @@ buildNpmPackage (finalAttrs: {
   # Match upstream's Docker image and its supported Node.js versions.
   nodejs = nodejs_24;
 
-  npmDepsHash = "sha256-r/EvaYf5mWMTJ5/MEBX2FmaNlt2pYLHyXPO1df0P2YE=";
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-rcjF/Ch99YVR+sKGeqx/QCCV+uqgKKORxzAWkdqjB6Y=";
   # Some dependencies require Angular 21, while upstream still uses Angular 20.
   npmFlags = [ "--legacy-peer-deps" ];
   npmBuildScript = "buildfrontend";
