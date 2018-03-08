From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-release: 0.6.2 -> 0.7.2
Date: Thu, 08 Mar 2018 17:42:28 +0000
Message-ID: <36543.patch.77998c453a56@nixpkgs.nixlore.dev>
In-Reply-To: <36543@nixpkgs.nixlore.dev>
References: <36543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36543/commits/77998c453a56cf1365a0709f8fc87fe2d47df169
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/xs14bywjij7rdz2drjgfz17fxmlxgcqm-github-release-0.7.2/bin/github-release -h` got 0 exit code
- ran `/nix/store/xs14bywjij7rdz2drjgfz17fxmlxgcqm-github-release-0.7.2/bin/github-release --help` got 0 exit code
- ran `/nix/store/xs14bywjij7rdz2drjgfz17fxmlxgcqm-github-release-0.7.2/bin/github-release --version` and found version 0.7.2
- found 0.7.2 with grep in /nix/store/xs14bywjij7rdz2drjgfz17fxmlxgcqm-github-release-0.7.2
- found 0.7.2 in filename of file in /nix/store/xs14bywjij7rdz2drjgfz17fxmlxgcqm-github-release-0.7.2
---
 pkgs/development/tools/github/github-release/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/github/github-release/default.nix b/pkgs/development/tools/github/github-release/default.nix
index 1ccd1061a136..ac9a9b462ac3 100644
--- a/pkgs/development/tools/github/github-release/default.nix
+++ b/pkgs/development/tools/github/github-release/default.nix
@@ -7,7 +7,7 @@ let
   metadata = assert linuxPredicate || bsdPredicate || darwinPredicate;
     if linuxPredicate then
       { arch = "linux-amd64";
-        sha256 = "0b3h0d0qsrjx99kcd2cf71xijh44wm5rpm2sr54snh3f7macj2p1";
+        sha256 = "0p0qj911nmmdj0r7wx3363gid8g4bm3my6mj3d6s4mwgh9lfisiz";
         archiveBinaryPath = "linux/amd64"; }
     else if bsdPredicate then
       { arch = "freebsd-amd64";
@@ -20,7 +20,7 @@ let
 in stdenv.mkDerivation rec {
   shortname = "github-release";
   name = "${shortname}-${version}";
-  version = "0.6.2";
+  version = "0.7.2";
 
   src = fetchurl {
     url = "https://github.com/aktau/github-release/releases/download/v${version}/${metadata.arch}-${shortname}.tar.bz2";
