From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Add gcc as explicit dependency
Date: Wed, 31 Jul 2019 02:19:07 +0000
Message-ID: <65619.patch.0f3d0fb48c18@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619/commits/0f3d0fb48c18222463cf47a36670b2a439b1c492
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This for some reason works on Linux but not Mac OS
---
 pkgs/applications/science/logic/ls4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
index 5eba66f18608..ca53fd9f66eb 100644
--- a/pkgs/applications/science/logic/ls4/default.nix
+++ b/pkgs/applications/science/logic/ls4/default.nix
@@ -1,11 +1,11 @@
-{ zlib, stdenv, fetchFromGitHub }:
+{ zlib, gcc, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "ls4";
 
   version = "unstable-2019-07-31";
 
-  buildInputs = [ zlib ];
+  buildInputs = [ zlib gcc ];
 
   preBuild = ''
   cd core
