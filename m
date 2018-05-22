From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] cmake_2_8: fix build after #28029
Date: Tue, 22 May 2018 15:53:40 +0000
Message-ID: <40925.patch.83c98f3656f4@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925/commits/83c98f3656f42a1dda415bfaf8b4a9ac2412694c
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cmake/2.8.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/build-managers/cmake/2.8.nix b/pkgs/development/tools/build-managers/cmake/2.8.nix
index e014276cd670..f6da92fe6219 100644
--- a/pkgs/development/tools/build-managers/cmake/2.8.nix
+++ b/pkgs/development/tools/build-managers/cmake/2.8.nix
@@ -77,6 +77,8 @@ stdenv.mkDerivation rec {
       configureFlags="--parallel=''${NIX_BUILD_CORES:-1} $configureFlags"
     '';
 
+  hardeningDisable = [ "format" ];
+
   meta = {
     homepage = https://cmake.org;
     description = "Cross-Platform Makefile Generator";
