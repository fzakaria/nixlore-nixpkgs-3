From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qmplay2: prefer to use vulkan-headers from nixpkgs
Date: Sun, 02 Aug 2026 19:02:52 +0000
Message-ID: <548515.patch.00c514678395@nixpkgs.nixlore.dev>
In-Reply-To: <548515@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515/commits/00c514678395859e833eb090e01ab6e0771ada3c
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmplay2/package.nix |  5 +----
 pkgs/by-name/qm/qmplay2/sources.nix | 16 ----------------
 2 files changed, 1 insertion(+), 20 deletions(-)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index f61570428ace..2cfc80016ca9 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -39,9 +39,6 @@
 
 let
   sources = callPackage ./sources.nix { };
-  vulkan-headers-qmplay2 = vulkan-headers.overrideAttrs (oldAttrs: {
-    inherit (sources.vulkan-headers-qmplay2) version src;
-  });
 in
 assert lib.elem qtVersion [
   "5"
@@ -82,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     libva
     libxcb
     taglib
-    vulkan-headers-qmplay2
+    vulkan-headers
     vulkan-tools
     deno
     expat
diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
index 2e40bfe1ca51..3712dfdd6682 100644
--- a/pkgs/by-name/qm/qmplay2/sources.nix
+++ b/pkgs/by-name/qm/qmplay2/sources.nix
@@ -17,22 +17,6 @@
     in
     self;
 
-  vulkan-headers-qmplay2 =
-    let
-      self = {
-        pname = "vulkan-headers";
-        version = "1.4.358";
-
-        src = fetchFromGitHub {
-          owner = "KhronosGroup";
-          repo = "Vulkan-Headers";
-          tag = "v${self.version}";
-          hash = "sha256-SrfDWSp7DmGHT+fM09gry9L4x6BDWxoUi3Qtbi1qg2I=";
-        };
-      };
-    in
-    self;
-
   qmvk = {
     pname = "qmvk";
     version = "0-unstable-2026-06-21";
