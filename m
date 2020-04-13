From: =?utf-8?q?Holger_W=C3=BCnsche?= <holger.o.wuensche@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost: check clang version
Date: Mon, 13 Apr 2020 14:07:05 +0000
Message-ID: <85156.patch.556b0e89ca6e@nixpkgs.nixlore.dev>
In-Reply-To: <85156@nixpkgs.nixlore.dev>
References: <85156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85156/commits/556b0e89ca6e7732219d63a8d2c6a9bba39ebeef
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boost <1.69 can't be compiled with clang >=8. This commit adds an assert
to catch the error early on.
---
 pkgs/development/libraries/boost/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 828635e10c63..7fe3c185c04a 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -28,6 +28,9 @@ assert enableShared || enableStatic;
 assert enablePython -> stdenv.hostPlatform == stdenv.buildPlatform;
 assert enableNumpy -> enablePython;
 
+# Boost <1.69 can't be build with clang >8, because pth was removed
+assert with stdenv.lib; ((toolset == "clang" && !(versionOlder stdenv.cc.version "8.0.0")) -> !(versionOlder version "1.69"));
+
 with stdenv.lib;
 let
 
