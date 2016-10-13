From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cmake: bootstrap in parallel
Date: Thu, 13 Oct 2016 13:10:26 +0000
Message-ID: <19514.patch.48d7c7751a4a@nixpkgs.nixlore.dev>
In-Reply-To: <19514@nixpkgs.nixlore.dev>
References: <19514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19514/commits/48d7c7751a4a320a8bc68a54f9c528aa9bea1482
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on previous commit so this happens without needing stdenv.glibc.
---
 pkgs/development/tools/build-managers/cmake/2.8.nix     | 1 +
 pkgs/development/tools/build-managers/cmake/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/tools/build-managers/cmake/2.8.nix b/pkgs/development/tools/build-managers/cmake/2.8.nix
index 52c577aedb35..a197c69edff5 100644
--- a/pkgs/development/tools/build-managers/cmake/2.8.nix
+++ b/pkgs/development/tools/build-managers/cmake/2.8.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
         --subst-var-by libc_bin ${getBin cc.libc} \
         --subst-var-by libc_dev ${getDev cc.libc} \
         --subst-var-by libc_lib ${getLib cc.libc}
+      configureFlags="--parallel=''${NIX_BUILD_CORES:-1} $configureFlags"
     '';
 
   meta = {
diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 012ece041b21..9cc8d9875708 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation rec {
         --subst-var-by libc_lib ${getLib cc.libc}
       substituteInPlace Modules/FindCxxTest.cmake \
         --replace "$""{PYTHON_EXECUTABLE}" ${stdenv.shell}
+      configureFlags="--parallel=''${NIX_BUILD_CORES:-1} $configureFlags"
     '';
   configureFlags =
     [ "--docdir=share/doc/${name}"
