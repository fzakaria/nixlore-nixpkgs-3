From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Override CC compiler in ls4
Date: Wed, 31 Jul 2019 02:19:08 +0000
Message-ID: <65619.patch.15ab65a211a5@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619/commits/15ab65a211a5beb30ba6161918750fc54fe412cf
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mac it ends up being clang, which doesn't work. We need g++
---
 pkgs/applications/science/logic/ls4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
index ca53fd9f66eb..51a0909c99e8 100644
--- a/pkgs/applications/science/logic/ls4/default.nix
+++ b/pkgs/applications/science/logic/ls4/default.nix
@@ -1,6 +1,6 @@
-{ zlib, gcc, stdenv, fetchFromGitHub }:
+{ zlib, gcc, stdenv, fetchFromGitHub, overrideCC }:
 
-stdenv.mkDerivation rec {
+(overrideCC stdenv gcc).mkDerivation rec {
   pname = "ls4";
 
   version = "unstable-2019-07-31";
