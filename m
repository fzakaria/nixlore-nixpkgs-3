From: "Ivan Sorokin" <vanyacpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expose gcov, gcc-ar, gcc-ranlib and others gcc tools in gcc-wrapper (fixes #86272)
Date: Tue, 19 May 2020 21:14:26 +0000
Message-ID: <88202.patch.09dd212d771a@nixpkgs.nixlore.dev>
In-Reply-To: <88202@nixpkgs.nixlore.dev>
References: <88202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88202/commits/09dd212d771afd86654a4e96076cd0f4ba64235f
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 1b7c5750727a..adf9ad9829fd 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -217,6 +217,14 @@ stdenv.mkDerivation {
 
     + optionalString cc.langGo or false ''
       wrap ${targetPrefix}gccgo $wrapper $ccPath/${targetPrefix}gccgo
+    ''
+    + optionalString cc.isGNU or false ''
+      ln -s $ccPath/${targetPrefix}gcc-ar $out/bin/${targetPrefix}gcc-ar
+      ln -s $ccPath/${targetPrefix}gcc-nm $out/bin/${targetPrefix}gcc-nm
+      ln -s $ccPath/${targetPrefix}gcc-ranlib $out/bin/${targetPrefix}gcc-ranlib
+      ln -s $ccPath/${targetPrefix}gcov $out/bin/${targetPrefix}gcov
+      ln -s $ccPath/${targetPrefix}gcov-dump $out/bin/${targetPrefix}gcov-dump
+      ln -s $ccPath/${targetPrefix}gcov-tool $out/bin/${targetPrefix}gcov-tool
     '';
 
   strictDeps = true;
