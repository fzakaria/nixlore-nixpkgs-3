From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: introduce isBootstrap for conditionals
Date: Thu, 12 Jul 2018 21:33:02 +0000
Message-ID: <43439.patch.bc87bf76a513@nixpkgs.nixlore.dev>
In-Reply-To: <43439@nixpkgs.nixlore.dev>
References: <43439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43439/commits/bc87bf76a513fb84f9f07b8861f4e586ff52beed
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for conditionals like optional dependencies that we don't
need when bootstrapping the stdenv, reducing the set of build time
dependencies that are required for a full rebuild.
---
 pkgs/stdenv/darwin/default.nix  | 3 ++-
 pkgs/stdenv/generic/default.nix | 3 +++
 pkgs/stdenv/linux/default.nix   | 1 +
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 366be3915802..78113b89a305 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -132,7 +132,8 @@ in rec {
 
         extraAttrs = {
           inherit platform;
-          parent = last;
+          isBootstrap = true;
+          parent      = last;
 
           # This is used all over the place so I figured I'd just leave it here for now
           secure-format-patch = ./darwin-secure-format.patch;
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 2eac9e58daa6..51c18881d8b8 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -125,6 +125,9 @@ let
         isi686 isx86_64 is64bit isAarch32 isAarch64 isMips isBigEndian;
       isArm = builtins.trace "stdenv.isArm is deprecated after 18.03" hostPlatform.isArm;
 
+      # Whether this is an stdenv from one of the bootstrap stages.
+      isBootstrap = false;
+
       # Whether we should run paxctl to pax-mark binaries.
       needsPax = isLinux;
 
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index ef46bdeb2133..07c82781b6e2 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -107,6 +107,7 @@ let
           # Having the proper 'platform' in all the stdenvs allows getting proper
           # linuxHeaders for example.
           inherit platform;
+          isBootstrap = true;
         };
         overrides = self: super: (overrides self super) // { fetchurl = thisStdenv.fetchurlBoot; };
       };
