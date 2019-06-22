From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bazel: disable dm-sonnet downstream test
Date: Sat, 22 Jun 2019 08:33:53 +0000
Message-ID: <63645.patch.aba1bdd06481@nixpkgs.nixlore.dev>
In-Reply-To: <63645@nixpkgs.nixlore.dev>
References: <63645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63645/commits/aba1bdd0648139961b6abd58ab18378f8f6ca5e0
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index 3a94b335522d..8c19c0021d10 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -235,9 +235,10 @@ stdenv.mkDerivation rec {
       downstream = recurseIntoAttrs ({
         inherit bazel-watcher;
       }
-      // (lib.optionalAttrs stdenv.isLinux {
           # dm-sonnet is only packaged for linux
-          dm-sonnet-linux = python3.pkgs.dm-sonnet;
+      // (lib.optionalAttrs stdenv.isLinux {
+          # TODO(timokau) dm-sonnet is broken currently
+          # dm-sonnet-linux = python3.pkgs.dm-sonnet;
       }));
     };
 
