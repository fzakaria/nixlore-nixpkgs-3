From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/32] go-mockery_2: enable version check
Date: Sun, 13 Dec 2026 18:40:46 +0000
Message-ID: <601965.patch.7903ddeb438e@nixpkgs.nixlore.dev>
In-Reply-To: <601965@nixpkgs.nixlore.dev>
References: <601965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601965/commits/7903ddeb438e39a561ed0f268595ad7758081b70
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I69bbfa2ff29049c8509b10ae8cdfb6146a6a6964
---
 pkgs/by-name/go/go-mockery_2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-mockery_2/package.nix b/pkgs/by-name/go/go-mockery_2/package.nix
index 01cf7991d71c..4ec6bfa89cb9 100644
--- a/pkgs/by-name/go/go-mockery_2/package.nix
+++ b/pkgs/by-name/go/go-mockery_2/package.nix
@@ -36,9 +36,9 @@ buildGo127Module (finalAttrs: {
 
   subPackages = [ "." ];
 
-  nativeCheckInputs = [
-    versionCheckHook
-  ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "HOME" ];
 
   meta = {
     homepage = "https://github.com/vektra/mockery";
