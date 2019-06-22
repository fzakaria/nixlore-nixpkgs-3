From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bazel: execute dm-sonnet test only on linux
Date: Sat, 22 Jun 2019 08:33:52 +0000
Message-ID: <63645.patch.8c06e63c804f@nixpkgs.nixlore.dev>
In-Reply-To: <63645@nixpkgs.nixlore.dev>
References: <63645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63645/commits/8c06e63c804ff1ca101a53ad068e0a194c566630
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index a8c4ffcb85b0..3a94b335522d 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -232,10 +232,13 @@ stdenv.mkDerivation rec {
 
       # downstream packages using buildBazelPackage
       # fixed-output hashes of the fetch phase need to be spot-checked manually
-      downstream = recurseIntoAttrs {
-        inherit (python3.pkgs) dm-sonnet;
+      downstream = recurseIntoAttrs ({
         inherit bazel-watcher;
-      };
+      }
+      // (lib.optionalAttrs stdenv.isLinux {
+          # dm-sonnet is only packaged for linux
+          dm-sonnet-linux = python3.pkgs.dm-sonnet;
+      }));
     };
 
   # update the list of workspace dependencies
