From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] Tweaks
Date: Thu, 04 Jul 2019 22:53:29 +0000
Message-ID: <64319.patch.37927cd39541@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/37927cd395417576665ffc39f405df417c781686
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 9586e0b020f9..6ffc51bf3b9b 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -1,5 +1,4 @@
 { clangStdenv,
-  stdenv,
   python,
   fetchFromGitHub,
   libffi,
@@ -24,7 +23,8 @@
 let
   # For using cling as a library (i.e. with xeus-cling)
   clingFull = clangStdenv.mkDerivation rec {
-    name = "cling";
+    pname = "cling";
+    version = "0.7";
 
     src = fetchgit {
       url = "http://root.cern.ch/git/clang.git";
