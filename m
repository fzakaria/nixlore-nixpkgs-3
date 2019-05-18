From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MacVim is outdated
Date: Sat, 18 May 2019 12:58:26 +0000
Message-ID: <61672.c493675303@nixpkgs.nixlore.dev>
In-Reply-To: <61672@nixpkgs.nixlore.dev>
References: <61672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61672#issuecomment-493675303
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have MacOS? I don't, so I can't test. Would you be willing to try to upgrade it?
We can guide you - The maintainer @cstrahan probably the best.

That should be a start:
```diff
--- i/pkgs/applications/editors/vim/macvim.nix
+++ w/pkgs/applications/editors/vim/macvim.nix
@@ -6,13 +6,13 @@
 stdenv.mkDerivation rec {
   name = "macvim-${version}";
 
-  version = "7.4.909";
+  version = "8.1.950";  # Maybe we shouldn't use the vim version but the macvim snapshot number
 
   src = fetchFromGitHub {
     owner = "macvim-dev";
     repo = "macvim";
-    rev = "75aa7774645adb586ab9010803773bd80e659254";
-    sha256 = "0k04jimbms6zffh8i8fjm2y51q01m5kga2n4djipd3pxij1qy89y";
+    rev = "snapshot-155";
+    sha256 = "16v6amkjcgggmbkd9mlranw8hz67jpfjzys5ispp0g128y2sqkb7";
   };
 
   enableParallelBuilding = true;
@@ -103,9 +103,8 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    broken = true; # needs ruby 2.2
     description = "Vim - the text editor - for macOS";
-    homepage    = https://github.com/b4winckler/macvim;
+    homepage    = "https://github.com/macvim-dev/macvim";
     license = licenses.vim;
     maintainers = with maintainers; [ cstrahan ];
     platforms   = platforms.darwin;
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index 39c08f1143b..58582fa4c3e 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -20425,7 +20425,10 @@ in
 
   vimiv = callPackage ../applications/graphics/vimiv { };
 
-  macvim = callPackage ../applications/editors/vim/macvim.nix { stdenv = clangStdenv; };
+  macvim = callPackage ../applications/editors/vim/macvim.nix {
+    stdenv = clangStdenv;
+    ruby = ruby_2_6;
+  };
```
