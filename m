From: "Alexander Flatter" <flatter@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: Don't apply no-darwin-cflags
Date: Thu, 02 Jul 2015 09:12:41 +0000
Message-ID: <8597.patch.60c33c16a0a1@nixpkgs.nixlore.dev>
In-Reply-To: <8597@nixpkgs.nixlore.dev>
References: <8597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8597/commits/60c33c16a0a1c3ab4f2b093c215d5f43f213fece
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The no-darwin-cflags patch does not apply cleanly anymore, but
apparently it's also not necessary.
---
 pkgs/development/web/nodejs/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index c8f2d94e40ac..151033bfe249 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -47,9 +47,6 @@ in stdenv.mkDerivation {
 
   patches = if stdenv.isDarwin then [ ./no-xcode.patch ] else null;
 
-  postPatch = if stdenv.isDarwin then ''
-    (cd tools/gyp; patch -Np1 -i ${../../python-modules/gyp/no-darwin-cflags.patch})
-  '' else null;
 
   buildInputs = [ python which ]
     ++ (optional stdenv.isLinux utillinux)
