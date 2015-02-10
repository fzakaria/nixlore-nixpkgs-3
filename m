From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages.evil: add package 1.0.9
Date: Tue, 10 Feb 2015 22:04:00 +0000
Message-ID: <6293.patch.5e4d9f8e7026@nixpkgs.nixlore.dev>
In-Reply-To: <6293@nixpkgs.nixlore.dev>
References: <6293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6293/commits/5e4d9f8e7026c2c4426e03651787575892318f66
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/evil/default.nix      | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++--
 2 files changed, 35 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs-modes/evil/default.nix

diff --git a/pkgs/applications/editors/emacs-modes/evil/default.nix b/pkgs/applications/editors/emacs-modes/evil/default.nix
new file mode 100644
index 000000000000..2fba30d3cd07
--- /dev/null
+++ b/pkgs/applications/editors/emacs-modes/evil/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitorious, emacs, texinfo }:
+
+stdenv.mkDerivation rec {
+  name = "evil-mode-${version}";
+  version = "1.0.9";
+
+  src = fetchFromGitorious rec {
+    owner = "evil";
+    repo = owner;
+    rev = version;
+    #sha256 = "19flq0kfnwymh9dx3klsgbfnypsa85a82kxhmg3ayljhxp9g2qa2";
+    sha256 = "0frx1jp9ik7lpgrdbigxfyg0xv8r4bjgnzzi1wgdgir76rn6l9rm";
+  };
+
+  buildInputs = [ emacs texinfo ];
+
+  buildPhase = "make VERSION=${version} && cd doc && makeinfo evil.texi && cd -";
+
+  installPhase = ''
+    mkdir -p $out/share/{emacs/site-lisp,info}
+    cp *.el *.elc $out/share/emacs/site-lisp/
+    cp -v doc/evil.info $out/share/info/.
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://gitorious.org/evil/evil/";
+    description = "Evil mode for Emacs";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ edwtjo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eddf358ca6fa..9008ae5b4429 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8275,7 +8275,7 @@ let
   zookeeper = callPackage ../servers/zookeeper { };
 
   zookeeper_mt = callPackage ../development/libraries/zookeeper_mt { };
-  
+
   xquartz = callPackage ../servers/x11/xquartz { };
   quartz-wm = callPackage ../servers/x11/quartz-wm { stdenv = clangStdenv; };
 
@@ -8409,7 +8409,7 @@ let
     apple-source-releases = import ../os-specific/darwin/apple-source-releases { inherit stdenv fetchurl pkgs; };
   in apple-source-releases // rec {
 
-    cctools = callPackage (forceNativeDrv (callPackage ../os-specific/darwin/cctools/port.nix {}).cross) { 
+    cctools = callPackage (forceNativeDrv (callPackage ../os-specific/darwin/cctools/port.nix {}).cross) {
       cross = assert crossSystem != null; crossSystem;
       inherit maloader;
       xctoolchain = xcode.toolchain;
@@ -9903,6 +9903,8 @@ let
 
     ess = callPackage ../applications/editors/emacs-modes/ess { };
 
+    evil = callPackage ../applications/editors/emacs-modes/evil { };
+
     flycheck = callPackage ../applications/editors/emacs-modes/flycheck { };
 
     flymakeCursor = callPackage ../applications/editors/emacs-modes/flymake-cursor { };
