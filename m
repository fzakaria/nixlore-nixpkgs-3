From: "Andy Dirnberger" <andy.dirnberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darling: 11b51fw -> 0.2019.8
Date: Fri, 01 Nov 2019 21:03:36 +0000
Message-ID: <72484.patch.582fd96d6b7f@nixpkgs.nixlore.dev>
In-Reply-To: <72484@nixpkgs.nixlore.dev>
References: <72484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72484/commits/582fd96d6b7f3b21aa6d27e7ace1a067a4d9d487
X-GitHub-Login: dirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darling now has a release tag available on GitHub. This release includes
darlinghq/darling@c45e7204c7848729b89957f14ef1b3b742edb8af, a fix that
makes it possible to install on macOS. I'm not entirely sure why Darling
needs to be installed on macOS, but as long as it is, being able to
install it is important.

This will also switch from `fetchzip` to `fetchFromGitHub` which removes
a little of the overhead needed to install and clean up Darling.
---
 pkgs/os-specific/darwin/darling/default.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/darwin/darling/default.nix b/pkgs/os-specific/darwin/darling/default.nix
index 846831d0a879..e53a62ffa2e3 100644
--- a/pkgs/os-specific/darwin/darling/default.nix
+++ b/pkgs/os-specific/darwin/darling/default.nix
@@ -1,19 +1,15 @@
-{stdenv, lib, fetchzip}:
+{stdenv, lib, fetchFromGitHub}:
 
 stdenv.mkDerivation rec {
   pname = "darling";
   name = pname;
+  version = "0.2019.8";
 
-  src = fetchzip {
-    url = "https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz";
-    sha256 = "11b51fw47nl505h63bgx5kqiyhf3glhp1q6jkpb6nqfislnzzkrf";
-    postFetch = ''
-      # Get rid of case conflict
-      mkdir $out
-      cd $out
-      tar -xzf $downloadedFile --strip-components=1
-      rm -r $out/src/libm
-    '';
+  src = fetchFromGitHub {
+    owner = "darlinghq";
+    repo = "darling";
+    rev = "v${version}";
+    sha256 = "1v3isad22fxn7vcs7yzy0j1wvsfgzk9mrszpigl17di4bgq2xri3";
   };
 
   # only packaging sandbox for now
