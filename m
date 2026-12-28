From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopher: 3.0.19 -> 4.0.0
Date: Mon, 28 Dec 2026 23:33:58 +0000
Message-ID: <608724.patch.8a31e6974a9a@nixpkgs.nixlore.dev>
In-Reply-To: <608724@nixpkgs.nixlore.dev>
References: <608724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608724/commits/8a31e6974a9ae7e1935231fc5d7524d2eccfa5b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jgoerzen/gopher/releases/tag/release%2F4.0.0

Co-Authored-By: sternenseemann <sternenseemann@systemli.org>
---
 pkgs/by-name/go/gopher/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/gopher/package.nix b/pkgs/by-name/go/gopher/package.nix
index 3e34fbcad6b8..0809cfb1a6de 100644
--- a/pkgs/by-name/go/gopher/package.nix
+++ b/pkgs/by-name/go/gopher/package.nix
@@ -3,30 +3,33 @@
   stdenv,
   fetchFromGitHub,
   ncurses,
+  check,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gopher";
-  version = "3.0.19";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "jgoerzen";
     repo = "gopher";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-8J63TnC3Yq7+64PPLrlPEueMa9D/eWkPsb08t1+rPAA=";
+    hash = "sha256-Hgo6I7Wz49SKQ1QM3CvpNF+gi+O4XNxi8NHlXlp3d9o=";
   };
 
   buildInputs = [ ncurses ];
 
-  # C23 (GCC 15 default) rejects K&R empty-parens declarations as no-arg functions
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
-
   preConfigure = "export LIBS=-lncurses";
 
+  # tests/unit/test_fileio.c:813:F:core:test_fork_failure:0: Assertion 'setrlimit(7, &old) == 0' failed: setrlimit(7, &old) == -1, 0 == 0
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  __darwinAllowLocalNetworking = finalAttrs.doCheck;
+  checkInputs = [ check ];
+
   meta = {
     homepage = "http://gopher.quux.org:70/devel/gopher";
     description = "Ncurses gopher client";
-    platforms = lib.platforms.linux; # clang doesn't like local regex.h
+    platforms = lib.platforms.unix;
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ sternenseemann ];
   };
