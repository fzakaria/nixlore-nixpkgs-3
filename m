From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] darwin.binutils: add myself as maintainer
Date: Thu, 09 May 2019 07:38:45 +0000
Message-ID: <61180.patch.896a4686f67d@nixpkgs.nixlore.dev>
In-Reply-To: <61180@nixpkgs.nixlore.dev>
References: <61180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61180/commits/896a4686f67d0c96d5a9da902ef2ddc2d3c80f1c
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c5639650b83c556b3f017523475184aa6c42a2cf)
---
 pkgs/os-specific/darwin/binutils/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/darwin/binutils/default.nix b/pkgs/os-specific/darwin/binutils/default.nix
index db33b78a4aba..5ba4371c3bba 100644
--- a/pkgs/os-specific/darwin/binutils/default.nix
+++ b/pkgs/os-specific/darwin/binutils/default.nix
@@ -52,4 +52,8 @@ stdenv.mkDerivation {
   passthru = {
     inherit targetPrefix;
   };
+
+  meta = {
+    maintainers = with stdenv.lib.maintainers; [ matthewbauer ];
+  };
 }
