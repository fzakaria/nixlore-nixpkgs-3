From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release(-lib).nix: optionally allow building unfree packages
Date: Mon, 27 Feb 2017 16:31:40 +0000
Message-ID: <23243.patch.97fc4eb46092@nixpkgs.nixlore.dev>
In-Reply-To: <23243@nixpkgs.nixlore.dev>
References: <23243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23243/commits/97fc4eb4609204f7be302ce6b3f5a73383f750b2
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to create a personal nixpkgs channel containing some unfree
packages. This adds 'allowUnfree' parameter so that more of the release
infrastructure can be reused.

The default is still to not build unfree packages, so for nixpkgs this
is no functional change.
---
 pkgs/top-level/release-lib.nix | 5 +++--
 pkgs/top-level/release.nix     | 4 +++-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index 5fe87711c016..bdcf09a4170d 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -1,15 +1,16 @@
 { supportedSystems
 , packageSet ? (import ../..)
 , scrubJobs ? true
+, # Don't build packages marked as unfree
+  allowUnfree ? false
 }:
 
 with import ../../lib;
 
 rec {
 
-  # Ensure that we don't build packages marked as unfree.
   allPackages = args: packageSet (args // {
-    config.allowUnfree = false;
+    config.allowUnfree = allowUnfree;
     config.inHydra = true;
   });
 
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index c301ceb1530d..3722baff9a9a 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -15,9 +15,11 @@
   supportedSystems ? [ "x86_64-linux" "i686-linux" "x86_64-darwin" ]
 , # Strip most of attributes when evaluating to spare memory usage
   scrubJobs ? true
+, # Don't build packages marked as unfree
+  allowUnfree ? false
 }:
 
-with import ./release-lib.nix { inherit supportedSystems scrubJobs; };
+with import ./release-lib.nix { inherit supportedSystems scrubJobs allowUnfree; };
 
 let
 
