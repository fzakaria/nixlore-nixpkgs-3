From: "jaysa68" <git@jaysa.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] etcd_3_6: fix test with Go 1.27
Date: Sun, 27 Dec 2026 16:30:56 +0000
Message-ID: <608124.patch.8afde39059af@nixpkgs.nixlore.dev>
In-Reply-To: <608124@nixpkgs.nixlore.dev>
References: <608124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608124/commits/8afde39059af5bc62fa76581f6f6b5068e5d92fb
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92f1114f1db638e63592bbec5923369cdea579e6)
---
 pkgs/by-name/et/etcd_3_6/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/et/etcd_3_6/package.nix b/pkgs/by-name/et/etcd_3_6/package.nix
index 89078671cdc7..f77de9e10f75 100644
--- a/pkgs/by-name/et/etcd_3_6/package.nix
+++ b/pkgs/by-name/et/etcd_3_6/package.nix
@@ -1,6 +1,7 @@
 {
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
   installShellFiles,
   lib,
   nixosTests,
@@ -54,6 +55,17 @@ let
 
     modRoot = "./server";
 
+    patches = [
+      (fetchpatch {
+        name = "go_1_27.patch";
+        url = "https://github.com/etcd-io/etcd/commit/b5b40fba5e69f6662fff673d1ffe5c2ce2e3b863.patch";
+        includes = [
+          "server/embed/config_test.go"
+        ];
+        hash = "sha256-mNboTMWuK9Y6/7bBXflOcxGIPnBjTqIctBKNXgKzSCU=";
+      })
+    ];
+
     preInstall = ''
       mv $GOPATH/bin/{server,etcd}
     '';
