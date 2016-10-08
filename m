From: "Ji-Haeng Huh" <jihaeng.huh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jre8_headless: 'minimal' attribute is added to 'openjdk-darwin/8.nix' so that jre8_headless can be evaluated without an error
Date: Sat, 08 Oct 2016 04:10:15 +0000
Message-ID: <19348.patch.3b66a3df27b4@nixpkgs.nixlore.dev>
In-Reply-To: <19348@nixpkgs.nixlore.dev>
References: <19348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19348/commits/3b66a3df27b4197f084fbee38cff9ef4720071fb
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk-darwin/8.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/openjdk-darwin/8.nix b/pkgs/development/compilers/openjdk-darwin/8.nix
index bcafca16022e..a1d3bc81afad 100644
--- a/pkgs/development/compilers/openjdk-darwin/8.nix
+++ b/pkgs/development/compilers/openjdk-darwin/8.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, unzip, setJavaClassPath }:
+{ stdenv, fetchurl, unzip, setJavaClassPath, minimal ? false }:
 let
   jdk = stdenv.mkDerivation {
     name = "zulu1.8.0_66-8.11.0.1";
