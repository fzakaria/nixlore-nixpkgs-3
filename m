From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk: Don't statically link C++ runtime.
Date: Sun, 07 Jul 2013 22:02:11 +0000
Message-ID: <730.patch.0599c523d9b1@nixpkgs.nixlore.dev>
In-Reply-To: <730@nixpkgs.nixlore.dev>
References: <730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/730/commits/0599c523d9b1cd3dab8f8446ddbae3be8ea8dda3
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a build error (https://github.com/NixOS/nixpkgs/issues/707).
Thanks to
http://mail.openjdk.java.net/pipermail/build-dev/2012-January/005349.html
---
 pkgs/development/compilers/openjdk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/openjdk/default.nix b/pkgs/development/compilers/openjdk/default.nix
index 0be36379f33a..d7e42d38948f 100644
--- a/pkgs/development/compilers/openjdk/default.nix
+++ b/pkgs/development/compilers/openjdk/default.nix
@@ -108,6 +108,7 @@ stdenv.mkDerivation rec {
     "DEVTOOLS_PATH="
     "UNIXCOMMAND_PATH="
     "BOOTDIR=${jdk}"
+    "STATIC_CXX=false"
   ];
 
   configurePhase = ''
