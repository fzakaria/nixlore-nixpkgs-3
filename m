From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-chrome: 159.0.8154.58 -> 159.0.8154.107
Date: Tue, 15 Dec 2026 22:58:56 +0000
Message-ID: <602989.patch.00591f4dc9d4@nixpkgs.nixlore.dev>
In-Reply-To: <602989@nixpkgs.nixlore.dev>
References: <602989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602989/commits/00591f4dc9d4ffff557aa7b22595c5cbd1dd5313
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release announcement: https://chromereleases.googleblog.com/2026/12/stable-channel-update-for-desktop_0515809033.html

(cherry picked from commit c6c8e94ce18dd6f8e9142a793026bfc87d3ffb4e)
---
 pkgs/by-name/go/google-chrome/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 5312fa88113c..0dc42818e239 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -180,7 +180,7 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "159.0.8154.58";
+    version = "159.0.8154.107";
 
     src =
       let
@@ -195,8 +195,8 @@ let
         url = "https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_${finalAttrs.version}-1_${debArch}.deb";
         hash =
           {
-            amd64 = "sha256-WrnZPzqEorHZtfQO8FYaX2eiQsBzmIBUZU+Xui+pjpo=";
-            arm64 = "sha256-OJA5pk/mDGBHEjdnaHbRRtE9j/LcEEW8O+tZjqKzYm4=";
+            amd64 = "sha256-66DMhZz1pBUW/HTK/8/aVjDaOkTLiXQlAP0XJCRoX7I=";
+            arm64 = "sha256-6V+/ODJaMG5uriCviXuP42ImS1sobqriadGG/Ou7B+A=";
           }
           .${debArch};
       };
@@ -306,11 +306,11 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "159.0.8154.59";
+    version = "159.0.8154.108";
 
     src = fetchurl {
-      url = "https://dl.google.com/release2/chrome/acsnmcfjbwohrn4nfhkyvfjnlwza_159.0.8154.59/GoogleChrome-159.0.8154.59.dmg";
-      hash = "sha256-CDsP0zUl3LxaaV2jFcvoNYZ5jaboB3lUfceipgHahko=";
+      url = "https://dl.google.com/release2/chrome/adyw427vpw4om2faimd5t6gauaxq_159.0.8154.108/GoogleChrome-159.0.8154.108.dmg";
+      hash = "sha256-r/+o0NhztiNrHWDdy7ON+EgLjbvLNsqBCxjXbgLcLvQ=";
     };
 
     dontPatch = true;
