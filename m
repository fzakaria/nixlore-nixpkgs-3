From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/92] google-chrome: 159.0.8154.107 -> 159.0.8154.112
Date: Fri, 18 Dec 2026 20:43:52 +0000
Message-ID: <604396.patch.c7b8919018be@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/c7b8919018be446b8ef0889c27d21445e7a3f720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release announcement: https://chromereleases.googleblog.com/2026/12/stable-channel-update-for-desktop_01147941507.html

(cherry picked from commit aa0b591b82a06760df983d51d6d8ea292a4b24f9)
---
 pkgs/by-name/go/google-chrome/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 21798a68f6de..c8bda681bee1 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -181,7 +181,7 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "159.0.8154.107";
+    version = "159.0.8154.112";
 
     src =
       let
@@ -196,8 +196,8 @@ let
         url = "https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_${finalAttrs.version}-1_${debArch}.deb";
         hash =
           {
-            amd64 = "sha256-66DMhZz1pBUW/HTK/8/aVjDaOkTLiXQlAP0XJCRoX7I=";
-            arm64 = "sha256-6V+/ODJaMG5uriCviXuP42ImS1sobqriadGG/Ou7B+A=";
+            amd64 = "sha256-QRRc0de0Wh5hOMtd1Xrzzq3VAGk8ARY4yb78i+jO3oQ=";
+            arm64 = "sha256-Uy7becNHQvLBpHRYGsUZwLy5+gqUKOaapYEzTlJkbVs=";
           }
           .${debArch};
       };
@@ -310,11 +310,11 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "159.0.8154.108";
+    version = "159.0.8154.113";
 
     src = fetchurl {
-      url = "https://dl.google.com/release2/chrome/adyw427vpw4om2faimd5t6gauaxq_159.0.8154.108/GoogleChrome-159.0.8154.108.dmg";
-      hash = "sha256-r/+o0NhztiNrHWDdy7ON+EgLjbvLNsqBCxjXbgLcLvQ=";
+      url = "https://dl.google.com/release2/chrome/khtsgx7k5hrysnek3qemxf6x4a_159.0.8154.113/GoogleChrome-159.0.8154.113.dmg";
+      hash = "sha256-pLMwJAXPcqKyE6h4UGETu8v2sxeFwTNmIrErl+j2M3w=";
     };
 
     dontPatch = true;
