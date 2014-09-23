From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] boost: Pass arguments to generic.nix
Date: Tue, 23 Sep 2014 17:22:59 +0000
Message-ID: <4238.patch.8d605dafc65e@nixpkgs.nixlore.dev>
In-Reply-To: <4238@nixpkgs.nixlore.dev>
References: <4238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4238/commits/8d605dafc65ede7c4d33178192807612527c911d
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.55.nix    | 2 +-
 pkgs/development/libraries/boost/1.56.nix    | 2 +-
 pkgs/development/libraries/boost/generic.nix | 1 +
 3 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/boost/1.55.nix b/pkgs/development/libraries/boost/1.55.nix
index 74f45039c3af..808ff912e7db 100644
--- a/pkgs/development/libraries/boost/1.55.nix
+++ b/pkgs/development/libraries/boost/1.55.nix
@@ -1,6 +1,6 @@
 { callPackage, fetchurl, ... } @ args:
 
-callPackage ./generic.nix (rec {
+callPackage ./generic.nix (args // rec {
   version = "1.55.0";
 
   src = fetchurl {
diff --git a/pkgs/development/libraries/boost/1.56.nix b/pkgs/development/libraries/boost/1.56.nix
index cb0383acd58c..fb62c2a07faf 100644
--- a/pkgs/development/libraries/boost/1.56.nix
+++ b/pkgs/development/libraries/boost/1.56.nix
@@ -1,6 +1,6 @@
 { callPackage, fetchurl, ... } @ args:
 
-callPackage ./generic.nix (rec {
+callPackage ./generic.nix (args // rec {
   version = "1.56.0";
 
   src = fetchurl {
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index fd784e0b6505..f4a78f201c9d 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -12,6 +12,7 @@
 
 # Attributes inherit from specific versions
 , version, src
+, ...
 }:
 
 # We must build at least one type of libraries
