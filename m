From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vagrant: make patches a list
Date: Tue, 06 Sep 2016 14:50:26 +0000
Message-ID: <18364.patch.ef9fe25d0b20@nixpkgs.nixlore.dev>
In-Reply-To: <18364@nixpkgs.nixlore.dev>
References: <18364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18364/commits/ef9fe25d0b20d90fa2ebc07231fa0c085337e452
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has more correct semantics, allows for multiple patches, and makes
using overrideDerivation to add/remove patches work as expected.
---
 pkgs/development/tools/vagrant/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index 3f3fd88580fa..c9987aea8325 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -33,11 +33,13 @@ in stdenv.mkDerivation rec {
     "-p1"
     "-d ./opt/vagrant/embedded/gems/gems/vagrant-${version}"
   ];
-  patches = (fetchpatch {
-    url = "https://patch-diff.githubusercontent.com/raw/mitchellh/vagrant/pull/7611.diff";
-    name = "fix_incorrect_ssh_keys_permissions.patch";
-    sha256 = "0lqa9xpg79ggp9fc8gzb5lv675ydj2p8l55bx4hs1hf8zz2c1hjf";
-  });
+  patches = [
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/mitchellh/vagrant/pull/7611.diff";
+      name = "fix_incorrect_ssh_keys_permissions.patch";
+      sha256 = "0lqa9xpg79ggp9fc8gzb5lv675ydj2p8l55bx4hs1hf8zz2c1hjf";
+    })
+  ];
 
   meta = with stdenv.lib; {
     description = "A tool for building complete development environments";
