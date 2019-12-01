From: "BananchickPasha" <smidy999green@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] new athame-zsh
Date: Sun, 01 Dec 2019 21:21:09 +0000
Message-ID: <74804.patch.4a73fd1f5432@nixpkgs.nixlore.dev>
In-Reply-To: <74804@nixpkgs.nixlore.dev>
References: <74804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74804/commits/4a73fd1f5432be20b47ec07eb4091da73762e0e7
X-GitHub-Login: BananchickPasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/athame-zsh.nix  | 34 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  4 +++-
 2 files changed, 37 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/shells/zsh/athame-zsh.nix

diff --git a/pkgs/shells/zsh/athame-zsh.nix b/pkgs/shells/zsh/athame-zsh.nix
new file mode 100644
index 000000000000..58e97d998826
--- /dev/null
+++ b/pkgs/shells/zsh/athame-zsh.nix
@@ -0,0 +1,34 @@
+{stdenv, vim, zsh, ncurses, isNeovim ? false}:
+let athame = fetchGit {
+      rev = "ded4200cb3312334d99ace794c4b308cd45f6b6e";
+      url = "https://github.com/ardagnir/athame";
+    };
+    vimbed = fetchGit {
+      rev = "6b8e8cb45353167988c7bbbe2d9cd4d41989e490";
+      url = "https://github.com/ardagnir/vimbed";
+    };
+    vimbin = if isNeovim then "${vim}/bin/nvim" else "${vim}/bin/vim";
+in
+zsh.overrideAttrs(o: {
+  pname = "athame-zsh";
+  unpackPhase = ''
+    tar xf $src
+    mv zsh-${o.version}/* ./
+    cp "${athame}/athame".* ./Src/Zle
+    cp ${athame}/athame_util.h ./Src/Zle
+    cp ${athame}/athame_zsh.h ./Src/Zle/athame_intermediary.h
+    cp -r ${vimbed} ./Src/Zle/vimbed
+    '';
+  #patches = o.upstreamPatches;
+  buildInputs = [vim ncurses zsh];
+  makeFlags = [
+    "ATHAME_VIM_BIN=${vimbin}"
+    #"SHLIB_LIBS=\"-lncurses -lutil\""
+    "ATHAME_USE_JOBS_DEFAULT=1"
+  ];
+  postPatch = ''
+    #echo \'#!/bin/sh\' > patcher.sh
+    #sed -i 's|-Wl,-rpath,$(libdir) ||g' support/shobj-conf
+    patch -p1 -i ${athame}/zsh.patch
+    '';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76fd9bb8c845..374e52c328fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -669,7 +669,9 @@ in
   };
 
   async = callPackage ../development/tools/async {};
-
+  
+  athame-zsh = callPackage ../shells/zsh/athame-zsh.nix {};
+  
   atheme = callPackage ../servers/irc/atheme { };
 
   atinout = callPackage ../tools/networking/atinout { };
