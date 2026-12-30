From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoprism: use tensorflow from python314
Date: Wed, 30 Dec 2026 05:11:39 +0000
Message-ID: <609289.patch.ee18e79d4434@nixpkgs.nixlore.dev>
In-Reply-To: <609289@nixpkgs.nixlore.dev>
References: <609289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609289/commits/ee18e79d443436ac6395ce293836116833ee8534
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoprism/backend.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index 94770064c4e3..1c24e335dd7c 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -2,7 +2,9 @@
   lib,
   buildGo127Module,
   coreutils,
-  python313,
+  # current packaged version of tensorflow (2.22) only supports up to python314
+  python3 ? python314,
+  python314,
   src,
   version,
   pkg-config,
@@ -12,9 +14,6 @@
 }:
 
 let
-  # tensorflow does not yet support python314: https://github.com/tensorflow/tensorflow/issues/102890
-  python3 = python313;
-
   # we need to copy these, to add the symlinks, so the linker actually finds these libraries
   libtensorflow = symlinkJoin {
     name = "libtensorflow";
