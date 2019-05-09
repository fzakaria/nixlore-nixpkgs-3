From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zmap: init at 2.1.1
Date: Thu, 09 May 2019 20:46:45 +0000
Message-ID: <61048.c491059988@nixpkgs.nixlore.dev>
In-Reply-To: <61048@nixpkgs.nixlore.dev>
References: <61048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61048#issuecomment-491059988
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also doing
```diff
diff --git a/pkgs/development/tools/parsing/byacc/default.nix b/pkgs/development/tools/parsing/byacc/default.nix
index ba1b8f27e7c..fe8b903180e 100644
--- a/pkgs/development/tools/parsing/byacc/default.nix
+++ b/pkgs/development/tools/parsing/byacc/default.nix
@@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  configureFlags = [
+    "--program-transform-name='s,^,b,'"
+  ];
+
   meta = with stdenv.lib; {
     description = "Berkeley YACC";
     homepage = https://invisible-island.net/byacc/byacc.html;
diff --git a/pkgs/tools/security/zmap/default.nix b/pkgs/tools/security/zmap/default.nix
index 9e509ed3d0e..03395cb492a 100644
--- a/pkgs/tools/security/zmap/default.nix
+++ b/pkgs/tools/security/zmap/default.nix
@@ -13,11 +13,6 @@ stdenv.mkDerivation rec {
     sha256 = "0yaahaiawkjk020hvsb8pndbrk8k10wxkfba1irp12a4sj6rywcs";
   };
 
-  postPatch = ''
-    substituteInPlace src/CMakeLists.txt \
-      --replace "byacc" "yacc"
-  '';
-
   cmakeFlags = [ "-DRESPECT_INSTALL_PREFIX_CONFIG=ON" ];
   dontUseCmakeBuildDir = true;
 
```

fixed the issue with `byacc` not being found for me...

##### not sure if there should be symlinks for backwards compat
