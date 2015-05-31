From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] bootstrapTools: Update to newly built versions
Date: Sun, 31 May 2015 02:39:05 +0000
Message-ID: <8082.patch.00f3d8eb6b7f@nixpkgs.nixlore.dev>
In-Reply-To: <8082@nixpkgs.nixlore.dev>
References: <8082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8082/commits/00f3d8eb6b7f5d1c811aaa23f1136792a7f4e993
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/bootstrap/armv5tel.nix |  8 ++++----
 pkgs/stdenv/linux/bootstrap/armv6l.nix   |  8 ++++----
 pkgs/stdenv/linux/bootstrap/armv7l.nix   |  8 ++++----
 pkgs/stdenv/linux/bootstrap/i686.nix     |  8 ++++----
 pkgs/stdenv/linux/bootstrap/x86_64.nix   | 13 ++++++++-----
 pkgs/stdenv/linux/default.nix            |  1 -
 6 files changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/stdenv/linux/bootstrap/armv5tel.nix b/pkgs/stdenv/linux/bootstrap/armv5tel.nix
index 082e60dde48d..1b59acc05efe 100644
--- a/pkgs/stdenv/linux/bootstrap/armv5tel.nix
+++ b/pkgs/stdenv/linux/bootstrap/armv5tel.nix
@@ -1,12 +1,12 @@
 {
   busybox = import <nix/fetchurl.nix> {
-    url = "http://vicerveza.homeunix.net/~viric/tmp/nix/busybox";
-    sha256 = "1vfadk3d2v0bsvmbaz1pvpn4g1vm7p751hkdxya1lkn5n1a9px5m";
+    url = "https://www.dropbox.com/s/j8czx0avy9phrbc/busybox?dl=1";
+    sha256 = "1czw6hsh8dcqkvahwr73g3yg2g9wyc2v62fpz3ikfgnlnma4v9pk";
     executable = true;
   };
 
   bootstrapTools = import <nix/fetchurl.nix> {
-    url = "http://vicerveza.homeunix.net/~viric/tmp/nix/bootstrap-tools.tar.xz";
-    sha256 = "39df65053bab50bc2975060c4da177266e263f30c2afba231a97d23f4c471eb8";
+    url = "https://www.dropbox.com/s/hll4bt74tyscro0/bootstrap-tools.tar.xz?dl=1";
+    sha256 = "d9a207ce74c3e05d71b6bbbf9a045b2af3c53b4f33e708a6869fbc011723f3c1";
   };
 }
diff --git a/pkgs/stdenv/linux/bootstrap/armv6l.nix b/pkgs/stdenv/linux/bootstrap/armv6l.nix
index 34429413e73d..321ffcc89e04 100644
--- a/pkgs/stdenv/linux/bootstrap/armv6l.nix
+++ b/pkgs/stdenv/linux/bootstrap/armv6l.nix
@@ -1,12 +1,12 @@
 {
   busybox = import <nix/fetchurl.nix> {
-    url = https://dl.dropboxusercontent.com/s/4705ffxjrxxqnh2/busybox?dl=0;
-    sha256 = "032maafy4akcdgccpxdxrza29pkcpm81g8kh1hv8bj2rvssly3z2";
+    url = "https://www.dropbox.com/s/juwm6smucb3ovbf/busybox?dl=1";
+    sha256 = "1s527y1d01ch7byrhr91yfqyz9884q2gmck1f02la787lbk98qlv";
     executable = true;
   };
 
   bootstrapTools = import <nix/fetchurl.nix> {
-    url = https://dl.dropboxusercontent.com/s/pen8ieymeqqdvqn/bootstrap-tools.tar.xz?dl=0;
-    sha256 = "0kjpjwi6qw82ca02ppsih3bnhc3y150q23k9d56xzscs0xf5d0dv";
+    url = "https://www.dropbox.com/s/k3597ob1vss73en/bootstrap-tools.tar.xz?dl=1";
+    sha256 = "5fc435357b9059aa2cea01d6fbc383640da6232c41bbdd432885a4b39cab18d1";
   };
 }
diff --git a/pkgs/stdenv/linux/bootstrap/armv7l.nix b/pkgs/stdenv/linux/bootstrap/armv7l.nix
index a6225f455de9..03d17cca134f 100644
--- a/pkgs/stdenv/linux/bootstrap/armv7l.nix
+++ b/pkgs/stdenv/linux/bootstrap/armv7l.nix
@@ -1,12 +1,12 @@
 {
   busybox = import <nix/fetchurl.nix> {
-    url = https://dl.dropboxusercontent.com/s/rowzme529tc5svq/busybox?dl=0;
-    sha256 = "18793riwv9r1bgz6zv03c84cd0v26gxsm8wd2c7gjrwwyfg46ls4";
+    url = "https://www.dropbox.com/s/us0xzgbfmvbcban/busybox?dl=1";
+    sha256 = "05h6yrqmw7pvjl15a1f4v0x3k90157cvbkc2h2pjry4mzfbj3ig4";
     executable = true;
   };
 
   bootstrapTools = import <nix/fetchurl.nix> {
-    url = https://dl.dropboxusercontent.com/s/3jr4s5449t7zjlj/bootstrap-tools.tar.xz?dl=0;
-    sha256 = "1qyp871dajz5mi3yaw9sndwh4yrh1jj184wjjwaf6dpr3jir4kyd";
+    url = "https://www.dropbox.com/s/lhjyxloe8wzt37w/bootstrap-tools.tar.xz?dl=1";
+    sha256 = "7a33b7de185f6aef6325d1d59321880486578ea27bbaccdb659aa102f775ecb8";
   };
 }
diff --git a/pkgs/stdenv/linux/bootstrap/i686.nix b/pkgs/stdenv/linux/bootstrap/i686.nix
index e02bb1e83d34..54d87e05c10d 100644
--- a/pkgs/stdenv/linux/bootstrap/i686.nix
+++ b/pkgs/stdenv/linux/bootstrap/i686.nix
@@ -1,12 +1,12 @@
 {
   busybox = import <nix/fetchurl.nix> {
-    url = http://tarballs.nixos.org/stdenv-linux/i686/8d66a51a872af1ab58edc68a2ebddcc79958b563/busybox;
-    sha256 = "9278001d11bb0359d0cc1b30bd5c9823f0b9c65db127d6dfcc1f6bbc000d15a0";
+    url = "https://www.dropbox.com/s/y0dmuojwabpce49/busybox?dl=1";
+    sha256 = "0qpl446hnzmdfk92hnfxwl12dxdihrdpmn9qmcmiwc4009f5saq2";
     executable = true;
   };
 
   bootstrapTools = import <nix/fetchurl.nix> {
-    url = http://tarballs.nixos.org/stdenv-linux/i686/8d66a51a872af1ab58edc68a2ebddcc79958b563/bootstrap-tools.tar.xz;
-    sha256 = "6bc27ce9b08adcca0298f5fe80fe67f5bbb2dffdd1d8666fd44cb76ace198a25";
+    url = "https://www.dropbox.com/s/f7h7w1jh5ty1qmw/bootstrap-tools.tar.xz?dl=1";
+    sha256 = "21048fc553a1c3eaddfc37e011b69019ce684bdfe6d2fc9ae771757be932ef0c";
   };
 }
diff --git a/pkgs/stdenv/linux/bootstrap/x86_64.nix b/pkgs/stdenv/linux/bootstrap/x86_64.nix
index df803dae032b..eeb2bc05b25e 100644
--- a/pkgs/stdenv/linux/bootstrap/x86_64.nix
+++ b/pkgs/stdenv/linux/bootstrap/x86_64.nix
@@ -1,9 +1,12 @@
-# Use busybox for i686-linux since it works on x86_64-linux as well.
-(import ./i686.nix) //
-
 {
+  busybox = import <nix/fetchurl.nix> {
+    url = "https://www.dropbox.com/s/554i0atsslnhd2b/busybox?dl=1";
+    sha256 = "12rbxw15850q1y9n84a8xmg1r2gi3hma70f6iv42q8m5221v6zaf";
+    executable = true;
+  };
+
   bootstrapTools = import <nix/fetchurl.nix> {
-    url = http://tarballs.nixos.org/stdenv-linux/x86_64/8d66a51a872af1ab58edc68a2ebddcc79958b563/bootstrap-tools.tar.xz;
-    sha256 = "325230b74d3d98f62ddcb595543887d09cd8421745a4eda229d2a87a1f1ed336";
+    url = "https://www.dropbox.com/s/q947b3agmpv30xt/bootstrap-tools.tar.xz?dl=1";
+    sha256 = "5b8ef7fc963ff5b2b6555073bed1e3bde8d0e8a95ba769f9d44d716c8de11dc5";
   };
 }
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 804e2695e303..01c98b85026d 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -19,7 +19,6 @@ rec {
     else if system == "armv5tel-linux" then import ./bootstrap/armv5tel.nix
     else if system == "armv6l-linux" then import ./bootstrap/armv6l.nix
     else if system == "armv7l-linux" then import ./bootstrap/armv7l.nix
-    else if system == "mips64el-linux" then import ./bootstrap/loongson2f.nix
     else abort "unsupported platform for the pure Linux stdenv";
 
 
