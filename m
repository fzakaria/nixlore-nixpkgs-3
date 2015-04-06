From: "dnhgff" <null@dnhgff.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-plugins: update youcompleteme to build with latest llvmPackages
Date: Mon, 06 Apr 2015 16:22:26 +0000
Message-ID: <7217.patch.faf23cd8ab43@nixpkgs.nixlore.dev>
In-Reply-To: <7217@nixpkgs.nixlore.dev>
References: <7217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7217/commits/faf23cd8ab437dc2e55710385eb217be8ad4fc87
X-GitHub-Login: itcowed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 6a8a019f9463..56dd79f2837b 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -544,15 +544,18 @@ rec {
     };
   };
 
-  YouCompleteMe = buildVimPlugin { 
+  YouCompleteMe = buildVimPlugin {
     src = fetchgit {
-      rev = "56dc60ddc88d075902a5f13f10446923b009ad2f";
-      url = "https://github.com/Valloric/YouCompleteMe.git";
-      sha256 = "1i4qv2g9vhd8999iv7ly0pxyp9l99dzq3rjf4snkb8rpcrimgbkj";
+      rev = "2f8109020644ad28e5cd795c29bc1150f87b3cb4";
+      url = "https://github.com/Valloric/YouCompleteMe";
+      sha256 = "15d3dhxan602qxz2wixjf4pjrf210qwa51ckzyjyh5kqak9lx8pi";
      };
-    name = "youcompleteme-2015-03-25";
+    name = "youcompleteme-2015-03-27";
 
-    buildInputs = [ python cmake llvmPackages.clang ];
+    buildInputs = [
+      python cmake
+      llvmPackages.clang-unwrapped llvmPackages.llvm
+    ];
 
     configurePhase = ":";
 
