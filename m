From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] chromium: Make the channel available as an attribute
Date: Thu, 20 Feb 2014 14:46:48 +0000
Message-ID: <1798.patch.2ec73fef7fde@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798/commits/2ec73fef7fde0117d954f0c11feb119710f3e129
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ricardo M. Correia <rcorreia@wizy.org>
---
 pkgs/applications/networking/browsers/chromium/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                            | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index b97d57e810dc..5a8ca4c61e60 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -270,7 +270,7 @@ in stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    inherit sandbox binPath;
+    inherit sandbox binPath channel;
   };
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a30c1fee8b61..14d700931a05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9214,6 +9214,7 @@ let
   wordnet = callPackage ../applications/misc/wordnet { };
 
   wrapChromium = browser: let
+    channel = browser.channel;
     cfg = stdenv.lib.attrByPath [ browser.packageName ] {} config;
     pepperPlugins = [];
     pepperFlags = toString (map (x: x.pepperFlags) pepperPlugins);
