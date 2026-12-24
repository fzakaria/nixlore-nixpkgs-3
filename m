From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.nox: fix build
Date: Thu, 24 Dec 2026 17:28:16 +0000
Message-ID: <606980.patch.44af7f131dfc@nixpkgs.nixlore.dev>
In-Reply-To: <606980@nixpkgs.nixlore.dev>
References: <606980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606980/commits/44af7f131dfc654da68df57f2b0cc865ebbda528
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nox/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
index 9b8b11f11b91..430d479355e4 100644
--- a/pkgs/development/python-modules/nox/default.nix
+++ b/pkgs/development/python-modules/nox/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   # build-system
   hatchling,
@@ -38,6 +39,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-c845eFRmSLvkQet6sUM9fsRUdr+LoGkMj25LFAWeIuw=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/wntrblm/nox/commit/a83055e377388ea27cf18f571a6ebbeeaf46ffb3.patch?full_index=1";
+      hash = "sha256-h0uHnoHLhIHeu3SaaJDW2MiZ32uxDiqrfDt8eX2HR+Y=";
+    })
+  ];
+
   build-system = [ hatchling ];
 
   dependencies = [
