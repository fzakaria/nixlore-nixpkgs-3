From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openscad: compile the correct version number
Date: Thu, 25 Apr 2013 06:43:08 +0000
Message-ID: <489.patch.7c3c839fb6d7@nixpkgs.nixlore.dev>
In-Reply-To: <489@nixpkgs.nixlore.dev>
References: <489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489/commits/7c3c839fb6d7368409c6a5684088499fc46a58d1
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default version info that is compiled into openscad is the build
date(!). Force the version to the actual release version instead.
---
 pkgs/applications/graphics/openscad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/openscad/default.nix b/pkgs/applications/graphics/openscad/default.nix
index 1f1bc052a6f0..64cbdb0ca9a0 100644
--- a/pkgs/applications/graphics/openscad/default.nix
+++ b/pkgs/applications/graphics/openscad/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   configurePhase = ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$(echo ${eigen}/include/eigen*) "
-    qmake PREFIX="$out"
+    qmake PREFIX="$out" VERSION=${version}
   '';
 
   doCheck = false;
