From: =?utf-8?q?Holger_W=C3=BCnsche?= <holger.o.wuensche@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] boost: check clang version
Date: Mon, 13 Apr 2020 11:35:03 +0000
Message-ID: <85143.patch.f830d2b460ad@nixpkgs.nixlore.dev>
In-Reply-To: <85143@nixpkgs.nixlore.dev>
References: <85143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85143/commits/f830d2b460adbe862b5f7abc30e66c069463d9e5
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
index 82bcd49592d4..39214c62ec59 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -28,6 +28,9 @@ assert enableShared || enableStatic;
 assert enablePython -> stdenv.hostPlatform == stdenv.buildPlatform;
 assert enableNumpy -> enablePython;
 
+# Boost <1.69 can't be build with clang >8, because pth was removed
+assert with stdenv.lib; ((toolset == "clang" && !(versionOlder stdenv.cc.version "8.0.0")) && !(versionOlder version "1.69"));
+
 with stdenv.lib;
 let
 
