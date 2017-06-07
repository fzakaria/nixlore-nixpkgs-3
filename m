From: "Mikael Brockman" <mikael@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost: enable static libraries on Darwin
Date: Wed, 07 Jun 2017 15:58:37 +0000
Message-ID: <26456.patch.dfa757d40996@nixpkgs.nixlore.dev>
In-Reply-To: <26456@nixpkgs.nixlore.dev>
References: <26456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26456/commits/dfa757d40996f260af2d581420014d702ac5af13
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be necessary for CMake/Boost projects to build on Darwin.

My test case was `solc`, which currently does not build on Darwin.
---
 pkgs/development/libraries/boost/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 174e9fe47769..d339d0ec77c0 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -5,7 +5,7 @@
 , enableSingleThreaded ? false
 , enableMultiThreaded ? true
 , enableShared ? !(stdenv.cross.libc or null == "msvcrt") # problems for now
-, enableStatic ? !enableShared
+, enableStatic ? !enableShared || stdenv.isDarwin
 , enablePIC ? false
 , enableExceptions ? false
 , taggedLayout ? ((enableRelease && enableDebug) || (enableSingleThreaded && enableMultiThreaded) || (enableShared && enableStatic))
