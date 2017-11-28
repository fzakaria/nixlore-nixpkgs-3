From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tlwg: don't depend on .git folder
Date: Tue, 28 Nov 2017 04:18:01 +0000
Message-ID: <32133.patch.e5203208e3a4@nixpkgs.nixlore.dev>
In-Reply-To: <32133@nixpkgs.nixlore.dev>
References: <32133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32133/commits/e5203208e3a4ef12fe8eaf42749f5dff0a84f86e
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is always kind of ugly.
---
 pkgs/data/fonts/tlwg/default.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/data/fonts/tlwg/default.nix b/pkgs/data/fonts/tlwg/default.nix
index 35964d7c64f8..90f1b1da908a 100644
--- a/pkgs/data/fonts/tlwg/default.nix
+++ b/pkgs/data/fonts/tlwg/default.nix
@@ -1,26 +1,26 @@
-{ stdenv, fetchgit, autoconf, automake, git, fontforge }:
+{ stdenv, fetchFromGitHub, autoreconfHook, fontforge }:
 
 stdenv.mkDerivation rec {
   name = "tlwg-${version}";
   version = "0.6.4";
 
-  src = fetchgit {
-   url = "https://github.com/tlwg/fonts-tlwg";
-   rev = "v${version}";
-   sha256 = "1agvarmcy467y1nk670j3vffgx7ihld4z1l2fpyhbybzqwdp708k";
-   leaveDotGit = true;
+  src = fetchFromGitHub {
+    owner = "tlwg";
+    repo = "fonts-tlwg";
+    rev = "v${version}";
+    sha256 = "13bx98ygyyizb15ybdv3856lkxhx1fss8f7aiqmp0lk9zgw4mqyk";
   };
 
-  preConfigure = ''
-    ./autogen.sh
-  '';
+  nativeBuildInputs = [ autoreconfHook ];
 
-  buildInputs = [ autoconf automake fontforge git ];
+  buildInputs = [ fontforge ];
+
+  preAutoreconf = "echo ${version} > VERSION";
 
   meta = with stdenv.lib; {
     description = "A collection of Thai scalable fonts available under free licenses";
     homepage = https://linux.thai.net/projects/fonts-tlwg;
-    license = [ licenses.gpl2 licenses.publicDomain licenses.lppl13c licenses.free ];
+    license = with licenses; [ gpl2 publicDomain lppl13c free ];
     platforms = platforms.unix;
     maintainers = [ maintainers.yrashk ];
   };
