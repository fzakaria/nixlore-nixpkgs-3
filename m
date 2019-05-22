From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] way-cooler: regenerate crates-io.nix
Date: Wed, 22 May 2019 11:07:10 +0000
Message-ID: <61876.patch.07bbae0bb721@nixpkgs.nixlore.dev>
In-Reply-To: <61876@nixpkgs.nixlore.dev>
References: <61876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61876/commits/07bbae0bb721d84d8ffca4fef57e090130fe7c36
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/way-cooler/crates-io.nix  | 754 ++++++++++--------
 1 file changed, 421 insertions(+), 333 deletions(-)

diff --git a/pkgs/applications/window-managers/way-cooler/crates-io.nix b/pkgs/applications/window-managers/way-cooler/crates-io.nix
index 29e256401919..955dfe9b44a1 100644
--- a/pkgs/applications/window-managers/way-cooler/crates-io.nix
+++ b/pkgs/applications/window-managers/way-cooler/crates-io.nix
@@ -10,6 +10,7 @@ rec {
   crates.aho_corasick."0.5.3" = deps: { features?(features_.aho_corasick."0.5.3" deps {}) }: buildRustCrate {
     crateName = "aho-corasick";
     version = "0.5.3";
+    description = "Fast multiple substring searching with finite state machines.";
     authors = [ "Andrew Gallant <jamslam@gmail.com>" ];
     sha256 = "1igab46mvgknga3sxkqc917yfff0wsjxjzabdigmh240p5qxqlnn";
     libName = "aho_corasick";
@@ -33,6 +34,7 @@ rec {
   crates.bitflags."0.4.0" = deps: { features?(features_.bitflags."0.4.0" deps {}) }: buildRustCrate {
     crateName = "bitflags";
     version = "0.4.0";
+    description = "A macro to generate structures which behave like bitflags.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "0an03kibhfcc0mcxf6a0mvbab0s7cggnvflw8jn0b15i351h828c";
     features = mkFeatures (features."bitflags"."0.4.0" or {});
@@ -48,6 +50,7 @@ rec {
   crates.bitflags."0.6.0" = deps: { features?(features_.bitflags."0.6.0" deps {}) }: buildRustCrate {
     crateName = "bitflags";
     version = "0.6.0";
+    description = "A macro to generate structures which behave like bitflags.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "1znq4b770mdp3kdj9yz199ylc2pmf8l5j2f281jjrcfhg1mm22h6";
   };
@@ -62,6 +65,7 @@ rec {
   crates.bitflags."0.7.0" = deps: { features?(features_.bitflags."0.7.0" deps {}) }: buildRustCrate {
     crateName = "bitflags";
     version = "0.7.0";
+    description = "A macro to generate structures which behave like bitflags.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "1hr72xg5slm0z4pxs2hiy4wcyx3jva70h58b7mid8l0a4c8f7gn5";
   };
@@ -76,17 +80,18 @@ rec {
   crates.bitflags."0.9.1" = deps: { features?(features_.bitflags."0.9.1" deps {}) }: buildRustCrate {
     crateName = "bitflags";
     version = "0.9.1";
+    description = "A macro to generate structures which behave like bitflags.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "18h073l5jd88rx4qdr95fjddr9rk79pb1aqnshzdnw16cfmb9rws";
     features = mkFeatures (features."bitflags"."0.9.1" or {});
   };
   features_.bitflags."0.9.1" = deps: f: updateFeatures f (rec {
     bitflags = fold recursiveUpdate {} [
-      { "0.9.1".default = (f.bitflags."0.9.1".default or true); }
-      { "0.9.1".example_generated =
-        (f.bitflags."0.9.1".example_generated or false) ||
+      { "0.9.1"."example_generated" =
+        (f.bitflags."0.9.1"."example_generated" or false) ||
         (f.bitflags."0.9.1".default or false) ||
         (bitflags."0.9.1"."default" or false); }
+      { "0.9.1".default = (f.bitflags."0.9.1".default or true); }
     ];
   }) [];
 
@@ -97,6 +102,7 @@ rec {
   crates.bitflags."1.0.4" = deps: { features?(features_.bitflags."1.0.4" deps {}) }: buildRustCrate {
     crateName = "bitflags";
     version = "1.0.4";
+    description = "A macro to generate structures which behave like bitflags.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "1g1wmz2001qmfrd37dnd5qiss5njrw26aywmg6yhkmkbyrhjxb08";
     features = mkFeatures (features."bitflags"."1.0.4" or {});
@@ -112,6 +118,7 @@ rec {
   crates.c_vec."1.2.1" = deps: { features?(features_.c_vec."1.2.1" deps {}) }: buildRustCrate {
     crateName = "c_vec";
     version = "1.2.1";
+    description = "Structures to wrap C arrays";
     authors = [ "Guillaume Gomez <guillaume1.gomez@gmail.com>" ];
     sha256 = "15gm72wx9kd0n51454i58rmpkmig8swghrj2440frxxi9kqg97xd";
   };
@@ -126,6 +133,7 @@ rec {
   crates.cairo_rs."0.2.0" = deps: { features?(features_.cairo_rs."0.2.0" deps {}) }: buildRustCrate {
     crateName = "cairo-rs";
     version = "0.2.0";
+    description = "Rust bindings for the Cairo library";
     authors = [ "The Gtk-rs Project Developers" ];
     sha256 = "0bcbhbyips15b7la4r43p4x57jv1w2ll8iwg9lxwvzz5k6c7iwvd";
     libName = "cairo";
@@ -148,25 +156,25 @@ rec {
   features_.cairo_rs."0.2.0" = deps: f: updateFeatures f (rec {
     c_vec."${deps.cairo_rs."0.2.0".c_vec}".default = true;
     cairo_rs = fold recursiveUpdate {} [
-      { "0.2.0".default = (f.cairo_rs."0.2.0".default or true); }
-      { "0.2.0".glib =
-        (f.cairo_rs."0.2.0".glib or false) ||
+      { "0.2.0"."glib" =
+        (f.cairo_rs."0.2.0"."glib" or false) ||
         (f.cairo_rs."0.2.0".use_glib or false) ||
         (cairo_rs."0.2.0"."use_glib" or false); }
-      { "0.2.0".glib-sys =
-        (f.cairo_rs."0.2.0".glib-sys or false) ||
+      { "0.2.0"."glib-sys" =
+        (f.cairo_rs."0.2.0"."glib-sys" or false) ||
         (f.cairo_rs."0.2.0".use_glib or false) ||
         (cairo_rs."0.2.0"."use_glib" or false); }
-      { "0.2.0".gtk-rs-lgpl-docs =
-        (f.cairo_rs."0.2.0".gtk-rs-lgpl-docs or false) ||
+      { "0.2.0"."gtk-rs-lgpl-docs" =
+        (f.cairo_rs."0.2.0"."gtk-rs-lgpl-docs" or false) ||
         (f.cairo_rs."0.2.0".embed-lgpl-docs or false) ||
         (cairo_rs."0.2.0"."embed-lgpl-docs" or false) ||
         (f.cairo_rs."0.2.0".purge-lgpl-docs or false) ||
         (cairo_rs."0.2.0"."purge-lgpl-docs" or false); }
-      { "0.2.0".use_glib =
-        (f.cairo_rs."0.2.0".use_glib or false) ||
+      { "0.2.0"."use_glib" =
+        (f.cairo_rs."0.2.0"."use_glib" or false) ||
         (f.cairo_rs."0.2.0".default or false) ||
         (cairo_rs."0.2.0"."default" or false); }
+      { "0.2.0".default = (f.cairo_rs."0.2.0".default or true); }
     ];
     cairo_sys_rs = fold recursiveUpdate {} [
       { "${deps.cairo_rs."0.2.0".cairo_sys_rs}"."png" =
@@ -203,6 +211,7 @@ rec {
   crates.cairo_sys_rs."0.4.0" = deps: { features?(features_.cairo_sys_rs."0.4.0" deps {}) }: buildRustCrate {
     crateName = "cairo-sys-rs";
     version = "0.4.0";
+    description = "FFI bindings to libcairo";
     authors = [ "The Gtk-rs Project Developers" ];
     sha256 = "062nxihlydci65pyy2ldn7djkc9sm7a5xvkl8pxrsxfxvfapm5br";
     libName = "cairo_sys";
@@ -221,15 +230,15 @@ rec {
   };
   features_.cairo_sys_rs."0.4.0" = deps: f: updateFeatures f (rec {
     cairo_sys_rs = fold recursiveUpdate {} [
-      { "0.4.0".default = (f.cairo_sys_rs."0.4.0".default or true); }
-      { "0.4.0".v1_12 =
-        (f.cairo_sys_rs."0.4.0".v1_12 or false) ||
+      { "0.4.0"."v1_12" =
+        (f.cairo_sys_rs."0.4.0"."v1_12" or false) ||
         (f.cairo_sys_rs."0.4.0".v1_14 or false) ||
         (cairo_sys_rs."0.4.0"."v1_14" or false); }
-      { "0.4.0".x11 =
-        (f.cairo_sys_rs."0.4.0".x11 or false) ||
+      { "0.4.0"."x11" =
+        (f.cairo_sys_rs."0.4.0"."x11" or false) ||
         (f.cairo_sys_rs."0.4.0".xlib or false) ||
         (cairo_sys_rs."0.4.0"."xlib" or false); }
+      { "0.4.0".default = (f.cairo_sys_rs."0.4.0".default or true); }
     ];
     libc."${deps.cairo_sys_rs."0.4.0".libc}".default = true;
     pkg_config."${deps.cairo_sys_rs."0.4.0".pkg_config}".default = true;
@@ -247,6 +256,7 @@ rec {
   crates.cc."1.0.25" = deps: { features?(features_.cc."1.0.25" deps {}) }: buildRustCrate {
     crateName = "cc";
     version = "1.0.25";
+    description = "A build-time dependency for Cargo build scripts to assist in invoking the native\nC compiler to compile native C code into a static archive to be linked into Rust\ncode.\n";
     authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
     sha256 = "0pd8fhjlpr5qan984frkf1c8nxrqp6827wmmfzhm2840229z2hq0";
     dependencies = mapFeatures features ([
@@ -255,11 +265,11 @@ rec {
   };
   features_.cc."1.0.25" = deps: f: updateFeatures f (rec {
     cc = fold recursiveUpdate {} [
-      { "1.0.25".default = (f.cc."1.0.25".default or true); }
-      { "1.0.25".rayon =
-        (f.cc."1.0.25".rayon or false) ||
+      { "1.0.25"."rayon" =
+        (f.cc."1.0.25"."rayon" or false) ||
         (f.cc."1.0.25".parallel or false) ||
         (cc."1.0.25"."parallel" or false); }
+      { "1.0.25".default = (f.cc."1.0.25".default or true); }
     ];
   }) [];
 
@@ -270,6 +280,7 @@ rec {
   crates.cfg_if."0.1.6" = deps: { features?(features_.cfg_if."0.1.6" deps {}) }: buildRustCrate {
     crateName = "cfg-if";
     version = "0.1.6";
+    description = "A macro to ergonomically define an item depending on a large number of #[cfg]\nparameters. Structured like an if-else chain, the first matching branch is the\nitem that gets emitted.\n";
     authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
     sha256 = "11qrix06wagkplyk908i3423ps9m9np6c4vbcq81s9fyl244xv3n";
   };
@@ -284,6 +295,7 @@ rec {
   crates.cloudabi."0.0.3" = deps: { features?(features_.cloudabi."0.0.3" deps {}) }: buildRustCrate {
     crateName = "cloudabi";
     version = "0.0.3";
+    description = "Low level interface to CloudABI. Contains all syscalls and related types.";
     authors = [ "Nuxi (https://nuxi.nl/) and contributors" ];
     sha256 = "1z9lby5sr6vslfd14d6igk03s7awf91mxpsfmsp3prxbxlk0x7h5";
     libPath = "cloudabi.rs";
@@ -295,8 +307,8 @@ rec {
   features_.cloudabi."0.0.3" = deps: f: updateFeatures f (rec {
     bitflags."${deps.cloudabi."0.0.3".bitflags}".default = true;
     cloudabi = fold recursiveUpdate {} [
-      { "0.0.3".bitflags =
-        (f.cloudabi."0.0.3".bitflags or false) ||
+      { "0.0.3"."bitflags" =
+        (f.cloudabi."0.0.3"."bitflags" or false) ||
         (f.cloudabi."0.0.3".default or false) ||
         (cloudabi."0.0.3"."default" or false); }
       { "0.0.3".default = (f.cloudabi."0.0.3".default or true); }
@@ -312,6 +324,7 @@ rec {
   crates.dbus."0.4.1" = deps: { features?(features_.dbus."0.4.1" deps {}) }: buildRustCrate {
     crateName = "dbus";
     version = "0.4.1";
+    description = "Bindings to D-Bus, which is a bus commonly used on Linux for inter-process communication.";
     authors = [ "David Henningsson <diwic@ubuntu.com>" ];
     sha256 = "0qw32qj2rys318h780klxlznkwg93dfimbn8mc34m4940l8v00g9";
     build = "build.rs";
@@ -339,6 +352,7 @@ rec {
   crates.dbus_macros."0.0.6" = deps: { features?(features_.dbus_macros."0.0.6" deps {}) }: buildRustCrate {
     crateName = "dbus-macros";
     version = "0.0.6";
+    description = "Convenient macros to use the dbus crate";
     authors = [ "Antoni Boucher <bouanto@zoho.com>" ];
     sha256 = "1nymk2hzzgyafyr5nfa4r4frx4hml3wlwgzfr9b69vmcvn3d2jyd";
     dependencies = mapFeatures features ([
@@ -359,6 +373,7 @@ rec {
   crates.dlib."0.3.1" = deps: { features?(features_.dlib."0.3.1" deps {}) }: buildRustCrate {
     crateName = "dlib";
     version = "0.3.1";
+    description = "Helper macros for handling manually loading optionnal system libraries.";
     authors = [ "Victor Berger <victor.berger@m4x.org>" ];
     sha256 = "11mhh6g9vszp2ay3r46x4capnnmvvhx5hcp74bapxjhiixqjfvkr";
     dependencies = mapFeatures features ([
@@ -380,6 +395,7 @@ rec {
   crates.dlib."0.4.1" = deps: { features?(features_.dlib."0.4.1" deps {}) }: buildRustCrate {
     crateName = "dlib";
     version = "0.4.1";
+    description = "Helper macros for handling manually loading optional system libraries.";
     authors = [ "Victor Berger <victor.berger@m4x.org>" ];
     sha256 = "0h5xm6lanbl6v9y16g592bia33g7xb0n0fg98pvz6nsvg0layxlk";
     dependencies = mapFeatures features ([
@@ -401,6 +417,7 @@ rec {
   crates.dtoa."0.4.3" = deps: { features?(features_.dtoa."0.4.3" deps {}) }: buildRustCrate {
     crateName = "dtoa";
     version = "0.4.3";
+    description = "Fast functions for printing floating-point primitives to an io::Write";
     authors = [ "David Tolnay <dtolnay@gmail.com>" ];
     sha256 = "1xysdxdm24sk5ysim7lps4r2qaxfnj0sbakhmps4d42yssx30cw8";
   };
@@ -415,6 +432,7 @@ rec {
   crates.dummy_rustwlc."0.7.1" = deps: { features?(features_.dummy_rustwlc."0.7.1" deps {}) }: buildRustCrate {
     crateName = "dummy-rustwlc";
     version = "0.7.1";
+    description = "A dummy version of the functions defined in rust-wlc, to be used in testing and for travis builds";
     authors = [ "Snirk Immington <snirk.immington@gmail.com>" "Preston Carpenter <APragmaticPlace@gmail.com>" ];
     sha256 = "13priwnxpjvmym6yh9v9x1230ca04cba7bzbnn21pbvqngis1y88";
     dependencies = mapFeatures features ([
@@ -445,6 +463,7 @@ rec {
   crates.env_logger."0.3.5" = deps: { features?(features_.env_logger."0.3.5" deps {}) }: buildRustCrate {
     crateName = "env_logger";
     version = "0.3.5";
+    description = "An logging implementation for `log` which is configured via an environment\nvariable.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "1mvxiaaqsyjliv1mm1qaagjqiccw11mdyi3n9h9rf8y6wj15zycw";
     dependencies = mapFeatures features ([
@@ -455,11 +474,11 @@ rec {
   };
   features_.env_logger."0.3.5" = deps: f: updateFeatures f (rec {
     env_logger = fold recursiveUpdate {} [
-      { "0.3.5".default = (f.env_logger."0.3.5".default or true); }
-      { "0.3.5".regex =
-        (f.env_logger."0.3.5".regex or false) ||
+      { "0.3.5"."regex" =
+        (f.env_logger."0.3.5"."regex" or false) ||
         (f.env_logger."0.3.5".default or false) ||
         (env_logger."0.3.5"."default" or false); }
+      { "0.3.5".default = (f.env_logger."0.3.5".default or true); }
     ];
     log."${deps.env_logger."0.3.5".log}".default = true;
     regex."${deps.env_logger."0.3.5".regex}".default = true;
@@ -475,6 +494,7 @@ rec {
   crates.fixedbitset."0.1.9" = deps: { features?(features_.fixedbitset."0.1.9" deps {}) }: buildRustCrate {
     crateName = "fixedbitset";
     version = "0.1.9";
+    description = "FixedBitSet is a simple bitset collection";
     authors = [ "bluss" ];
     sha256 = "1bkb5aq7h9p4rzlgxagnda1f0dd11q0qz41bmdy11z18q1p8igy1";
   };
@@ -489,6 +509,7 @@ rec {
   crates.fuchsia_zircon."0.3.3" = deps: { features?(features_.fuchsia_zircon."0.3.3" deps {}) }: buildRustCrate {
     crateName = "fuchsia-zircon";
     version = "0.3.3";
+    description = "Rust bindings for the Zircon kernel";
     authors = [ "Raph Levien <raph@google.com>" ];
     sha256 = "0jrf4shb1699r4la8z358vri8318w4mdi6qzfqy30p2ymjlca4gk";
     dependencies = mapFeatures features ([
@@ -512,6 +533,7 @@ rec {
   crates.fuchsia_zircon_sys."0.3.3" = deps: { features?(features_.fuchsia_zircon_sys."0.3.3" deps {}) }: buildRustCrate {
     crateName = "fuchsia-zircon-sys";
     version = "0.3.3";
+    description = "Low-level Rust bindings for the Zircon kernel";
     authors = [ "Raph Levien <raph@google.com>" ];
     sha256 = "08jp1zxrm9jbrr6l26bjal4dbm8bxfy57ickdgibsqxr1n9j3hf5";
   };
@@ -526,6 +548,7 @@ rec {
   crates.gcc."0.3.55" = deps: { features?(features_.gcc."0.3.55" deps {}) }: buildRustCrate {
     crateName = "gcc";
     version = "0.3.55";
+    description = "**Deprecated** crate, renamed to `cc`\n\nA build-time dependency for Cargo build scripts to assist in invoking the native\nC compiler to compile native C code into a static archive to be linked into Rust\ncode.\n";
     authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
     sha256 = "18qxv3hjdhp7pfcvbm2hvyicpgmk7xw8aii1l7fla8cxxbcrg2nz";
     dependencies = mapFeatures features ([
@@ -534,11 +557,11 @@ rec {
   };
   features_.gcc."0.3.55" = deps: f: updateFeatures f (rec {
     gcc = fold recursiveUpdate {} [
-      { "0.3.55".default = (f.gcc."0.3.55".default or true); }
-      { "0.3.55".rayon =
-        (f.gcc."0.3.55".rayon or false) ||
+      { "0.3.55"."rayon" =
+        (f.gcc."0.3.55"."rayon" or false) ||
         (f.gcc."0.3.55".parallel or false) ||
         (gcc."0.3.55"."parallel" or false); }
+      { "0.3.55".default = (f.gcc."0.3.55".default or true); }
     ];
   }) [];
 
@@ -546,76 +569,77 @@ rec {
 # end
 # gdk-pixbuf-0.2.0
 
-  crates.gdk-pixbuf."0.2.0" = deps: { features?(features_.gdk-pixbuf."0.2.0" deps {}) }: buildRustCrate {
+  crates.gdk_pixbuf."0.2.0" = deps: { features?(features_.gdk_pixbuf."0.2.0" deps {}) }: buildRustCrate {
     crateName = "gdk-pixbuf";
     version = "0.2.0";
+    description = "Rust bindings for the GdkPixbuf library";
     authors = [ "The Gtk-rs Project Developers" ];
     sha256 = "082z1s30haa59ax35wsv06mj8z8bhhq0fac36g01qa77kpiphj5y";
-    libName = "gdk-pixbuf";
+    libName = "gdk_pixbuf";
     build = "build.rs";
     dependencies = mapFeatures features ([
-      (crates."gdk_pixbuf_sys"."${deps."gdk-pixbuf"."0.2.0"."gdk_pixbuf_sys"}" deps)
-      (crates."glib"."${deps."gdk-pixbuf"."0.2.0"."glib"}" deps)
-      (crates."glib_sys"."${deps."gdk-pixbuf"."0.2.0"."glib_sys"}" deps)
-      (crates."gobject_sys"."${deps."gdk-pixbuf"."0.2.0"."gobject_sys"}" deps)
-      (crates."libc"."${deps."gdk-pixbuf"."0.2.0"."libc"}" deps)
+      (crates."gdk_pixbuf_sys"."${deps."gdk_pixbuf"."0.2.0"."gdk_pixbuf_sys"}" deps)
+      (crates."glib"."${deps."gdk_pixbuf"."0.2.0"."glib"}" deps)
+      (crates."glib_sys"."${deps."gdk_pixbuf"."0.2.0"."glib_sys"}" deps)
+      (crates."gobject_sys"."${deps."gdk_pixbuf"."0.2.0"."gobject_sys"}" deps)
+      (crates."libc"."${deps."gdk_pixbuf"."0.2.0"."libc"}" deps)
     ]);
 
     buildDependencies = mapFeatures features ([
 ]);
-    features = mkFeatures (features."gdk-pixbuf"."0.2.0" or {});
-  };
-  features_.gdk-pixbuf."0.2.0" = deps: f: updateFeatures f (rec {
-    gdk-pixbuf = fold recursiveUpdate {} [
-      { "0.2.0".default = (f.gdk-pixbuf."0.2.0".default or true); }
-      { "0.2.0".gtk-rs-lgpl-docs =
-        (f.gdk-pixbuf."0.2.0".gtk-rs-lgpl-docs or false) ||
-        (f.gdk-pixbuf."0.2.0".embed-lgpl-docs or false) ||
-        (gdk-pixbuf."0.2.0"."embed-lgpl-docs" or false) ||
-        (f.gdk-pixbuf."0.2.0".purge-lgpl-docs or false) ||
-        (gdk-pixbuf."0.2.0"."purge-lgpl-docs" or false); }
-      { "0.2.0".v2_28 =
-        (f.gdk-pixbuf."0.2.0".v2_28 or false) ||
-        (f.gdk-pixbuf."0.2.0".v2_30 or false) ||
-        (gdk-pixbuf."0.2.0"."v2_30" or false); }
-      { "0.2.0".v2_30 =
-        (f.gdk-pixbuf."0.2.0".v2_30 or false) ||
-        (f.gdk-pixbuf."0.2.0".v2_32 or false) ||
-        (gdk-pixbuf."0.2.0"."v2_32" or false); }
-      { "0.2.0".v2_32 =
-        (f.gdk-pixbuf."0.2.0".v2_32 or false) ||
-        (f.gdk-pixbuf."0.2.0".v2_36 or false) ||
-        (gdk-pixbuf."0.2.0"."v2_36" or false); }
+    features = mkFeatures (features."gdk_pixbuf"."0.2.0" or {});
+  };
+  features_.gdk_pixbuf."0.2.0" = deps: f: updateFeatures f (rec {
+    gdk_pixbuf = fold recursiveUpdate {} [
+      { "0.2.0"."gtk-rs-lgpl-docs" =
+        (f.gdk_pixbuf."0.2.0"."gtk-rs-lgpl-docs" or false) ||
+        (f.gdk_pixbuf."0.2.0".embed-lgpl-docs or false) ||
+        (gdk_pixbuf."0.2.0"."embed-lgpl-docs" or false) ||
+        (f.gdk_pixbuf."0.2.0".purge-lgpl-docs or false) ||
+        (gdk_pixbuf."0.2.0"."purge-lgpl-docs" or false); }
+      { "0.2.0"."v2_28" =
+        (f.gdk_pixbuf."0.2.0"."v2_28" or false) ||
+        (f.gdk_pixbuf."0.2.0".v2_30 or false) ||
+        (gdk_pixbuf."0.2.0"."v2_30" or false); }
+      { "0.2.0"."v2_30" =
+        (f.gdk_pixbuf."0.2.0"."v2_30" or false) ||
+        (f.gdk_pixbuf."0.2.0".v2_32 or false) ||
+        (gdk_pixbuf."0.2.0"."v2_32" or false); }
+      { "0.2.0"."v2_32" =
+        (f.gdk_pixbuf."0.2.0"."v2_32" or false) ||
+        (f.gdk_pixbuf."0.2.0".v2_36 or false) ||
+        (gdk_pixbuf."0.2.0"."v2_36" or false); }
+      { "0.2.0".default = (f.gdk_pixbuf."0.2.0".default or true); }
     ];
     gdk_pixbuf_sys = fold recursiveUpdate {} [
-      { "${deps.gdk-pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_28" =
-        (f.gdk_pixbuf_sys."${deps.gdk-pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_28" or false) ||
-        (gdk-pixbuf."0.2.0"."v2_28" or false) ||
-        (f."gdk-pixbuf"."0.2.0"."v2_28" or false); }
-      { "${deps.gdk-pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_30" =
-        (f.gdk_pixbuf_sys."${deps.gdk-pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_30" or false) ||
-        (gdk-pixbuf."0.2.0"."v2_30" or false) ||
-        (f."gdk-pixbuf"."0.2.0"."v2_30" or false); }
-      { "${deps.gdk-pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_32" =
-        (f.gdk_pixbuf_sys."${deps.gdk-pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_32" or false) ||
-        (gdk-pixbuf."0.2.0"."v2_32" or false) ||
-        (f."gdk-pixbuf"."0.2.0"."v2_32" or false); }
-      { "${deps.gdk-pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_36" =
-        (f.gdk_pixbuf_sys."${deps.gdk-pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_36" or false) ||
-        (gdk-pixbuf."0.2.0"."v2_36" or false) ||
-        (f."gdk-pixbuf"."0.2.0"."v2_36" or false); }
-      { "${deps.gdk-pixbuf."0.2.0".gdk_pixbuf_sys}".default = true; }
+      { "${deps.gdk_pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_28" =
+        (f.gdk_pixbuf_sys."${deps.gdk_pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_28" or false) ||
+        (gdk_pixbuf."0.2.0"."v2_28" or false) ||
+        (f."gdk_pixbuf"."0.2.0"."v2_28" or false); }
+      { "${deps.gdk_pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_30" =
+        (f.gdk_pixbuf_sys."${deps.gdk_pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_30" or false) ||
+        (gdk_pixbuf."0.2.0"."v2_30" or false) ||
+        (f."gdk_pixbuf"."0.2.0"."v2_30" or false); }
+      { "${deps.gdk_pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_32" =
+        (f.gdk_pixbuf_sys."${deps.gdk_pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_32" or false) ||
+        (gdk_pixbuf."0.2.0"."v2_32" or false) ||
+        (f."gdk_pixbuf"."0.2.0"."v2_32" or false); }
+      { "${deps.gdk_pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_36" =
+        (f.gdk_pixbuf_sys."${deps.gdk_pixbuf."0.2.0".gdk_pixbuf_sys}"."v2_36" or false) ||
+        (gdk_pixbuf."0.2.0"."v2_36" or false) ||
+        (f."gdk_pixbuf"."0.2.0"."v2_36" or false); }
+      { "${deps.gdk_pixbuf."0.2.0".gdk_pixbuf_sys}".default = true; }
     ];
-    glib."${deps.gdk-pixbuf."0.2.0".glib}".default = true;
-    glib_sys."${deps.gdk-pixbuf."0.2.0".glib_sys}".default = true;
-    gobject_sys."${deps.gdk-pixbuf."0.2.0".gobject_sys}".default = true;
-    libc."${deps.gdk-pixbuf."0.2.0".libc}".default = true;
+    glib."${deps.gdk_pixbuf."0.2.0".glib}".default = true;
+    glib_sys."${deps.gdk_pixbuf."0.2.0".glib_sys}".default = true;
+    gobject_sys."${deps.gdk_pixbuf."0.2.0".gobject_sys}".default = true;
+    libc."${deps.gdk_pixbuf."0.2.0".libc}".default = true;
   }) [
-    (features_.gdk_pixbuf_sys."${deps."gdk-pixbuf"."0.2.0"."gdk_pixbuf_sys"}" deps)
-    (features_.glib."${deps."gdk-pixbuf"."0.2.0"."glib"}" deps)
-    (features_.glib_sys."${deps."gdk-pixbuf"."0.2.0"."glib_sys"}" deps)
-    (features_.gobject_sys."${deps."gdk-pixbuf"."0.2.0"."gobject_sys"}" deps)
-    (features_.libc."${deps."gdk-pixbuf"."0.2.0"."libc"}" deps)
+    (features_.gdk_pixbuf_sys."${deps."gdk_pixbuf"."0.2.0"."gdk_pixbuf_sys"}" deps)
+    (features_.glib."${deps."gdk_pixbuf"."0.2.0"."glib"}" deps)
+    (features_.glib_sys."${deps."gdk_pixbuf"."0.2.0"."glib_sys"}" deps)
+    (features_.gobject_sys."${deps."gdk_pixbuf"."0.2.0"."gobject_sys"}" deps)
+    (features_.libc."${deps."gdk_pixbuf"."0.2.0"."libc"}" deps)
   ];
 
 
@@ -625,6 +649,7 @@ rec {
   crates.gdk_pixbuf_sys."0.4.0" = deps: { features?(features_.gdk_pixbuf_sys."0.4.0" deps {}) }: buildRustCrate {
     crateName = "gdk-pixbuf-sys";
     version = "0.4.0";
+    description = "FFI bindings to libgdk_pixbuf-2.0";
     authors = [ "The Gtk-rs Project Developers" ];
     sha256 = "1r98zdqqik3hh1l10jmhhcjx59yk4m0bs9pc7hnkwp2p6gm968vp";
     libName = "gdk_pixbuf_sys";
@@ -645,19 +670,19 @@ rec {
   features_.gdk_pixbuf_sys."0.4.0" = deps: f: updateFeatures f (rec {
     bitflags."${deps.gdk_pixbuf_sys."0.4.0".bitflags}".default = true;
     gdk_pixbuf_sys = fold recursiveUpdate {} [
-      { "0.4.0".default = (f.gdk_pixbuf_sys."0.4.0".default or true); }
-      { "0.4.0".v2_28 =
-        (f.gdk_pixbuf_sys."0.4.0".v2_28 or false) ||
+      { "0.4.0"."v2_28" =
+        (f.gdk_pixbuf_sys."0.4.0"."v2_28" or false) ||
         (f.gdk_pixbuf_sys."0.4.0".v2_30 or false) ||
         (gdk_pixbuf_sys."0.4.0"."v2_30" or false); }
-      { "0.4.0".v2_30 =
-        (f.gdk_pixbuf_sys."0.4.0".v2_30 or false) ||
+      { "0.4.0"."v2_30" =
+        (f.gdk_pixbuf_sys."0.4.0"."v2_30" or false) ||
         (f.gdk_pixbuf_sys."0.4.0".v2_32 or false) ||
         (gdk_pixbuf_sys."0.4.0"."v2_32" or false); }
-      { "0.4.0".v2_32 =
-        (f.gdk_pixbuf_sys."0.4.0".v2_32 or false) ||
+      { "0.4.0"."v2_32" =
+        (f.gdk_pixbuf_sys."0.4.0"."v2_32" or false) ||
         (f.gdk_pixbuf_sys."0.4.0".v2_36 or false) ||
         (gdk_pixbuf_sys."0.4.0"."v2_36" or false); }
+      { "0.4.0".default = (f.gdk_pixbuf_sys."0.4.0".default or true); }
     ];
     gio_sys."${deps.gdk_pixbuf_sys."0.4.0".gio_sys}".default = true;
     glib_sys."${deps.gdk_pixbuf_sys."0.4.0".glib_sys}".default = true;
@@ -680,6 +705,7 @@ rec {
   crates.getopts."0.2.18" = deps: { features?(features_.getopts."0.2.18" deps {}) }: buildRustCrate {
     crateName = "getopts";
     version = "0.2.18";
+    description = "getopts-like option parsing.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "0c1m95wg8pkvdq4mwcd2v78r1lb6a5s3ljm7158dsl56mvzcwd5y";
     dependencies = mapFeatures features ([
@@ -700,6 +726,7 @@ rec {
   crates.gio_sys."0.4.0" = deps: { features?(features_.gio_sys."0.4.0" deps {}) }: buildRustCrate {
     crateName = "gio-sys";
     version = "0.4.0";
+    description = "FFI bindings to libgio-2.0";
     authors = [ "The Gtk-rs Project Developers" ];
     sha256 = "064lv6h3qfgjzc6pbbxgln24b2fq9gxzh78z6d7fwfa97azllv2l";
     libName = "gio_sys";
@@ -719,39 +746,39 @@ rec {
   features_.gio_sys."0.4.0" = deps: f: updateFeatures f (rec {
     bitflags."${deps.gio_sys."0.4.0".bitflags}".default = true;
     gio_sys = fold recursiveUpdate {} [
-      { "0.4.0".default = (f.gio_sys."0.4.0".default or true); }
-      { "0.4.0".v2_34 =
-        (f.gio_sys."0.4.0".v2_34 or false) ||
+      { "0.4.0"."v2_34" =
+        (f.gio_sys."0.4.0"."v2_34" or false) ||
         (f.gio_sys."0.4.0".v2_36 or false) ||
         (gio_sys."0.4.0"."v2_36" or false); }
-      { "0.4.0".v2_36 =
-        (f.gio_sys."0.4.0".v2_36 or false) ||
+      { "0.4.0"."v2_36" =
+        (f.gio_sys."0.4.0"."v2_36" or false) ||
         (f.gio_sys."0.4.0".v2_38 or false) ||
         (gio_sys."0.4.0"."v2_38" or false); }
-      { "0.4.0".v2_38 =
-        (f.gio_sys."0.4.0".v2_38 or false) ||
+      { "0.4.0"."v2_38" =
+        (f.gio_sys."0.4.0"."v2_38" or false) ||
         (f.gio_sys."0.4.0".v2_40 or false) ||
         (gio_sys."0.4.0"."v2_40" or false); }
-      { "0.4.0".v2_40 =
-        (f.gio_sys."0.4.0".v2_40 or false) ||
+      { "0.4.0"."v2_40" =
+        (f.gio_sys."0.4.0"."v2_40" or false) ||
         (f.gio_sys."0.4.0".v2_42 or false) ||
         (gio_sys."0.4.0"."v2_42" or false); }
-      { "0.4.0".v2_42 =
-        (f.gio_sys."0.4.0".v2_42 or false) ||
+      { "0.4.0"."v2_42" =
+        (f.gio_sys."0.4.0"."v2_42" or false) ||
         (f.gio_sys."0.4.0".v2_44 or false) ||
         (gio_sys."0.4.0"."v2_44" or false); }
-      { "0.4.0".v2_44 =
-        (f.gio_sys."0.4.0".v2_44 or false) ||
+      { "0.4.0"."v2_44" =
+        (f.gio_sys."0.4.0"."v2_44" or false) ||
         (f.gio_sys."0.4.0".v2_46 or false) ||
         (gio_sys."0.4.0"."v2_46" or false); }
-      { "0.4.0".v2_46 =
-        (f.gio_sys."0.4.0".v2_46 or false) ||
+      { "0.4.0"."v2_46" =
+        (f.gio_sys."0.4.0"."v2_46" or false) ||
         (f.gio_sys."0.4.0".v2_48 or false) ||
         (gio_sys."0.4.0"."v2_48" or false); }
-      { "0.4.0".v2_48 =
-        (f.gio_sys."0.4.0".v2_48 or false) ||
+      { "0.4.0"."v2_48" =
+        (f.gio_sys."0.4.0"."v2_48" or false) ||
         (f.gio_sys."0.4.0".v2_50 or false) ||
         (gio_sys."0.4.0"."v2_50" or false); }
+      { "0.4.0".default = (f.gio_sys."0.4.0".default or true); }
     ];
     glib_sys."${deps.gio_sys."0.4.0".glib_sys}".default = true;
     gobject_sys."${deps.gio_sys."0.4.0".gobject_sys}".default = true;
@@ -772,6 +799,7 @@ rec {
   crates.glib."0.3.1" = deps: { features?(features_.glib."0.3.1" deps {}) }: buildRustCrate {
     crateName = "glib";
     version = "0.3.1";
+    description = "Rust bindings for the GLib library";
     authors = [ "The Gtk-rs Project Developers" ];
     sha256 = "00s3n0pd8by1fk2l01mxmbnqq4ff6wadnkcf9jbjvr1l9bzgyqbl";
     dependencies = mapFeatures features ([
@@ -786,31 +814,31 @@ rec {
   features_.glib."0.3.1" = deps: f: updateFeatures f (rec {
     bitflags."${deps.glib."0.3.1".bitflags}".default = true;
     glib = fold recursiveUpdate {} [
-      { "0.3.1".default = (f.glib."0.3.1".default or true); }
-      { "0.3.1".v2_34 =
-        (f.glib."0.3.1".v2_34 or false) ||
+      { "0.3.1"."v2_34" =
+        (f.glib."0.3.1"."v2_34" or false) ||
         (f.glib."0.3.1".v2_38 or false) ||
         (glib."0.3.1"."v2_38" or false); }
-      { "0.3.1".v2_38 =
-        (f.glib."0.3.1".v2_38 or false) ||
+      { "0.3.1"."v2_38" =
+        (f.glib."0.3.1"."v2_38" or false) ||
         (f.glib."0.3.1".v2_40 or false) ||
         (glib."0.3.1"."v2_40" or false); }
-      { "0.3.1".v2_40 =
-        (f.glib."0.3.1".v2_40 or false) ||
+      { "0.3.1"."v2_40" =
+        (f.glib."0.3.1"."v2_40" or false) ||
         (f.glib."0.3.1".v2_44 or false) ||
         (glib."0.3.1"."v2_44" or false); }
-      { "0.3.1".v2_44 =
-        (f.glib."0.3.1".v2_44 or false) ||
+      { "0.3.1"."v2_44" =
+        (f.glib."0.3.1"."v2_44" or false) ||
         (f.glib."0.3.1".v2_46 or false) ||
         (glib."0.3.1"."v2_46" or false); }
-      { "0.3.1".v2_46 =
-        (f.glib."0.3.1".v2_46 or false) ||
+      { "0.3.1"."v2_46" =
+        (f.glib."0.3.1"."v2_46" or false) ||
         (f.glib."0.3.1".v2_48 or false) ||
         (glib."0.3.1"."v2_48" or false); }
-      { "0.3.1".v2_48 =
-        (f.glib."0.3.1".v2_48 or false) ||
+      { "0.3.1"."v2_48" =
+        (f.glib."0.3.1"."v2_48" or false) ||
         (f.glib."0.3.1".v2_50 or false) ||
         (glib."0.3.1"."v2_50" or false); }
+      { "0.3.1".default = (f.glib."0.3.1".default or true); }
     ];
     glib_sys = fold recursiveUpdate {} [
       { "${deps.glib."0.3.1".glib_sys}"."v2_34" =
@@ -879,6 +907,7 @@ rec {
   crates.glib_sys."0.4.0" = deps: { features?(features_.glib_sys."0.4.0" deps {}) }: buildRustCrate {
     crateName = "glib-sys";
     version = "0.4.0";
+    description = "FFI bindings to libglib-2.0";
     authors = [ "The Gtk-rs Project Developers" ];
     sha256 = "153i1zmk824hdf8agkaqcgddlwpvgng71n7bdpaav5f4zzlfyp2w";
     libName = "glib_sys";
@@ -896,35 +925,35 @@ rec {
   features_.glib_sys."0.4.0" = deps: f: updateFeatures f (rec {
     bitflags."${deps.glib_sys."0.4.0".bitflags}".default = true;
     glib_sys = fold recursiveUpdate {} [
-      { "0.4.0".default = (f.glib_sys."0.4.0".default or true); }
-      { "0.4.0".v2_34 =
-        (f.glib_sys."0.4.0".v2_34 or false) ||
+      { "0.4.0"."v2_34" =
+        (f.glib_sys."0.4.0"."v2_34" or false) ||
         (f.glib_sys."0.4.0".v2_36 or false) ||
         (glib_sys."0.4.0"."v2_36" or false); }
-      { "0.4.0".v2_36 =
-        (f.glib_sys."0.4.0".v2_36 or false) ||
+      { "0.4.0"."v2_36" =
+        (f.glib_sys."0.4.0"."v2_36" or false) ||
         (f.glib_sys."0.4.0".v2_38 or false) ||
         (glib_sys."0.4.0"."v2_38" or false); }
-      { "0.4.0".v2_38 =
-        (f.glib_sys."0.4.0".v2_38 or false) ||
+      { "0.4.0"."v2_38" =
+        (f.glib_sys."0.4.0"."v2_38" or false) ||
         (f.glib_sys."0.4.0".v2_40 or false) ||
         (glib_sys."0.4.0"."v2_40" or false); }
-      { "0.4.0".v2_40 =
-        (f.glib_sys."0.4.0".v2_40 or false) ||
+      { "0.4.0"."v2_40" =
+        (f.glib_sys."0.4.0"."v2_40" or false) ||
         (f.glib_sys."0.4.0".v2_44 or false) ||
         (glib_sys."0.4.0"."v2_44" or false); }
-      { "0.4.0".v2_44 =
-        (f.glib_sys."0.4.0".v2_44 or false) ||
+      { "0.4.0"."v2_44" =
+        (f.glib_sys."0.4.0"."v2_44" or false) ||
         (f.glib_sys."0.4.0".v2_46 or false) ||
         (glib_sys."0.4.0"."v2_46" or false); }
-      { "0.4.0".v2_46 =
-        (f.glib_sys."0.4.0".v2_46 or false) ||
+      { "0.4.0"."v2_46" =
+        (f.glib_sys."0.4.0"."v2_46" or false) ||
         (f.glib_sys."0.4.0".v2_48 or false) ||
         (glib_sys."0.4.0"."v2_48" or false); }
-      { "0.4.0".v2_48 =
-        (f.glib_sys."0.4.0".v2_48 or false) ||
+      { "0.4.0"."v2_48" =
+        (f.glib_sys."0.4.0"."v2_48" or false) ||
         (f.glib_sys."0.4.0".v2_50 or false) ||
         (glib_sys."0.4.0"."v2_50" or false); }
+      { "0.4.0".default = (f.glib_sys."0.4.0".default or true); }
     ];
     libc."${deps.glib_sys."0.4.0".libc}".default = true;
     pkg_config."${deps.glib_sys."0.4.0".pkg_config}".default = true;
@@ -941,6 +970,7 @@ rec {
   crates.gobject_sys."0.4.0" = deps: { features?(features_.gobject_sys."0.4.0" deps {}) }: buildRustCrate {
     crateName = "gobject-sys";
     version = "0.4.0";
+    description = "FFI bindings to libgobject-2.0";
     authors = [ "The Gtk-rs Project Developers" ];
     sha256 = "00zmcbzqfhn9w01cphhf3hbq8ldd9ajba7x07z59vv1gdq6wjzli";
     libName = "gobject_sys";
@@ -960,27 +990,27 @@ rec {
     bitflags."${deps.gobject_sys."0.4.0".bitflags}".default = true;
     glib_sys."${deps.gobject_sys."0.4.0".glib_sys}".default = true;
     gobject_sys = fold recursiveUpdate {} [
-      { "0.4.0".default = (f.gobject_sys."0.4.0".default or true); }
-      { "0.4.0".v2_34 =
-        (f.gobject_sys."0.4.0".v2_34 or false) ||
+      { "0.4.0"."v2_34" =
+        (f.gobject_sys."0.4.0"."v2_34" or false) ||
         (f.gobject_sys."0.4.0".v2_36 or false) ||
         (gobject_sys."0.4.0"."v2_36" or false); }
-      { "0.4.0".v2_36 =
-        (f.gobject_sys."0.4.0".v2_36 or false) ||
+      { "0.4.0"."v2_36" =
+        (f.gobject_sys."0.4.0"."v2_36" or false) ||
         (f.gobject_sys."0.4.0".v2_38 or false) ||
         (gobject_sys."0.4.0"."v2_38" or false); }
-      { "0.4.0".v2_38 =
-        (f.gobject_sys."0.4.0".v2_38 or false) ||
+      { "0.4.0"."v2_38" =
+        (f.gobject_sys."0.4.0"."v2_38" or false) ||
         (f.gobject_sys."0.4.0".v2_42 or false) ||
         (gobject_sys."0.4.0"."v2_42" or false); }
-      { "0.4.0".v2_42 =
-        (f.gobject_sys."0.4.0".v2_42 or false) ||
+      { "0.4.0"."v2_42" =
+        (f.gobject_sys."0.4.0"."v2_42" or false) ||
         (f.gobject_sys."0.4.0".v2_44 or false) ||
         (gobject_sys."0.4.0"."v2_44" or false); }
-      { "0.4.0".v2_44 =
-        (f.gobject_sys."0.4.0".v2_44 or false) ||
+      { "0.4.0"."v2_44" =
+        (f.gobject_sys."0.4.0"."v2_44" or false) ||
         (f.gobject_sys."0.4.0".v2_46 or false) ||
         (gobject_sys."0.4.0"."v2_46" or false); }
+      { "0.4.0".default = (f.gobject_sys."0.4.0".default or true); }
     ];
     libc."${deps.gobject_sys."0.4.0".libc}".default = true;
     pkg_config."${deps.gobject_sys."0.4.0".pkg_config}".default = true;
@@ -998,6 +1028,7 @@ rec {
   crates.itoa."0.3.4" = deps: { features?(features_.itoa."0.3.4" deps {}) }: buildRustCrate {
     crateName = "itoa";
     version = "0.3.4";
+    description = "Fast functions for printing integer primitives to an io::Write";
     authors = [ "David Tolnay <dtolnay@gmail.com>" ];
     sha256 = "1nfkzz6vrgj0d9l3yzjkkkqzdgs68y294fjdbl7jq118qi8xc9d9";
     features = mkFeatures (features."itoa"."0.3.4" or {});
@@ -1013,6 +1044,7 @@ rec {
   crates.json_macro."0.1.1" = deps: { features?(features_.json_macro."0.1.1" deps {}) }: buildRustCrate {
     crateName = "json_macro";
     version = "0.1.1";
+    description = "Pure json macro for rust_serialize. No need compiler features.";
     authors = [ "Denis Kolodin <deniskolodin@gmail.com>" ];
     sha256 = "0hl2934shpwqbszrq035valbdz9y8p7dza183brygy5dbvivcyqy";
     dependencies = mapFeatures features ([
@@ -1033,6 +1065,7 @@ rec {
   crates.kernel32_sys."0.2.2" = deps: { features?(features_.kernel32_sys."0.2.2" deps {}) }: buildRustCrate {
     crateName = "kernel32-sys";
     version = "0.2.2";
+    description = "Contains function definitions for the Windows API library kernel32. See winapi for types and constants.";
     authors = [ "Peter Atashian <retep998@gmail.com>" ];
     sha256 = "1lrw1hbinyvr6cp28g60z97w32w8vsk6pahk64pmrv2fmby8srfj";
     libName = "kernel32";
@@ -1061,6 +1094,7 @@ rec {
   crates.lazy_static."0.2.11" = deps: { features?(features_.lazy_static."0.2.11" deps {}) }: buildRustCrate {
     crateName = "lazy_static";
     version = "0.2.11";
+    description = "A macro for declaring lazily evaluated statics in Rust.";
     authors = [ "Marvin Löbel <loebel.marvin@gmail.com>" ];
     sha256 = "1x6871cvpy5b96yv4c7jvpq316fp5d4609s9py7qk6cd6x9k34vm";
     dependencies = mapFeatures features ([
@@ -1069,19 +1103,19 @@ rec {
   };
   features_.lazy_static."0.2.11" = deps: f: updateFeatures f (rec {
     lazy_static = fold recursiveUpdate {} [
-      { "0.2.11".compiletest_rs =
-        (f.lazy_static."0.2.11".compiletest_rs or false) ||
+      { "0.2.11"."compiletest_rs" =
+        (f.lazy_static."0.2.11"."compiletest_rs" or false) ||
         (f.lazy_static."0.2.11".compiletest or false) ||
         (lazy_static."0.2.11"."compiletest" or false); }
-      { "0.2.11".default = (f.lazy_static."0.2.11".default or true); }
-      { "0.2.11".nightly =
-        (f.lazy_static."0.2.11".nightly or false) ||
+      { "0.2.11"."nightly" =
+        (f.lazy_static."0.2.11"."nightly" or false) ||
         (f.lazy_static."0.2.11".spin_no_std or false) ||
         (lazy_static."0.2.11"."spin_no_std" or false); }
-      { "0.2.11".spin =
-        (f.lazy_static."0.2.11".spin or false) ||
+      { "0.2.11"."spin" =
+        (f.lazy_static."0.2.11"."spin" or false) ||
         (f.lazy_static."0.2.11".spin_no_std or false) ||
         (lazy_static."0.2.11"."spin_no_std" or false); }
+      { "0.2.11".default = (f.lazy_static."0.2.11".default or true); }
     ];
   }) [];
 
@@ -1092,6 +1126,7 @@ rec {
   crates.lazy_static."1.2.0" = deps: { features?(features_.lazy_static."1.2.0" deps {}) }: buildRustCrate {
     crateName = "lazy_static";
     version = "1.2.0";
+    description = "A macro for declaring lazily evaluated statics in Rust.";
     authors = [ "Marvin Löbel <loebel.marvin@gmail.com>" ];
     sha256 = "07p3b30k2akyr6xw08ggd5qiz5nw3vd3agggj360fcc1njz7d0ss";
     dependencies = mapFeatures features ([
@@ -1100,11 +1135,11 @@ rec {
   };
   features_.lazy_static."1.2.0" = deps: f: updateFeatures f (rec {
     lazy_static = fold recursiveUpdate {} [
-      { "1.2.0".default = (f.lazy_static."1.2.0".default or true); }
-      { "1.2.0".spin =
-        (f.lazy_static."1.2.0".spin or false) ||
+      { "1.2.0"."spin" =
+        (f.lazy_static."1.2.0"."spin" or false) ||
         (f.lazy_static."1.2.0".spin_no_std or false) ||
         (lazy_static."1.2.0"."spin_no_std" or false); }
+      { "1.2.0".default = (f.lazy_static."1.2.0".default or true); }
     ];
   }) [];
 
@@ -1115,6 +1150,7 @@ rec {
   crates.libc."0.2.44" = deps: { features?(features_.libc."0.2.44" deps {}) }: buildRustCrate {
     crateName = "libc";
     version = "0.2.44";
+    description = "A library for types and bindings to native C functions often found in libc or\nother common platform libraries.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "17a7p0lcf3qwl1pcxffdflgnx8zr2659mgzzg4zi5fnv1mlj3q6z";
     build = "build.rs";
@@ -1124,19 +1160,19 @@ rec {
   };
   features_.libc."0.2.44" = deps: f: updateFeatures f (rec {
     libc = fold recursiveUpdate {} [
-      { "0.2.44".align =
-        (f.libc."0.2.44".align or false) ||
+      { "0.2.44"."align" =
+        (f.libc."0.2.44"."align" or false) ||
         (f.libc."0.2.44".rustc-dep-of-std or false) ||
         (libc."0.2.44"."rustc-dep-of-std" or false); }
-      { "0.2.44".default = (f.libc."0.2.44".default or true); }
-      { "0.2.44".rustc-std-workspace-core =
-        (f.libc."0.2.44".rustc-std-workspace-core or false) ||
+      { "0.2.44"."rustc-std-workspace-core" =
+        (f.libc."0.2.44"."rustc-std-workspace-core" or false) ||
         (f.libc."0.2.44".rustc-dep-of-std or false) ||
         (libc."0.2.44"."rustc-dep-of-std" or false); }
-      { "0.2.44".use_std =
-        (f.libc."0.2.44".use_std or false) ||
+      { "0.2.44"."use_std" =
+        (f.libc."0.2.44"."use_std" or false) ||
         (f.libc."0.2.44".default or false) ||
         (libc."0.2.44"."default" or false); }
+      { "0.2.44".default = (f.libc."0.2.44".default or true); }
     ];
   }) [];
 
@@ -1147,6 +1183,7 @@ rec {
   crates.libloading."0.3.4" = deps: { features?(features_.libloading."0.3.4" deps {}) }: buildRustCrate {
     crateName = "libloading";
     version = "0.3.4";
+    description = "A safer binding to platform’s dynamic library loading utilities";
     authors = [ "Simonas Kazlauskas <libloading@kazlauskas.me>" ];
     sha256 = "1f2vy32cr434n638nv8sdf05iwa53q9q5ahlcpw1l9ywh1bcbhf1";
     build = "build.rs";
@@ -1182,6 +1219,7 @@ rec {
   crates.libloading."0.5.0" = deps: { features?(features_.libloading."0.5.0" deps {}) }: buildRustCrate {
     crateName = "libloading";
     version = "0.5.0";
+    description = "A safer binding to platform’s dynamic library loading utilities";
     authors = [ "Simonas Kazlauskas <libloading@kazlauskas.me>" ];
     sha256 = "11vzjaka1y979aril4ggwp33p35yz2isvx9m5w88r5sdcmq6iscn";
     build = "build.rs";
@@ -1214,6 +1252,7 @@ rec {
   crates.log."0.3.9" = deps: { features?(features_.log."0.3.9" deps {}) }: buildRustCrate {
     crateName = "log";
     version = "0.3.9";
+    description = "A lightweight logging facade for Rust\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "19i9pwp7lhaqgzangcpw00kc3zsgcqcx84crv07xgz3v7d3kvfa2";
     dependencies = mapFeatures features ([
@@ -1276,11 +1315,11 @@ rec {
         (log."0.3.9"."use_std" or false) ||
         (f."log"."0.3.9"."use_std" or false); }
       { "${deps.log."0.3.9".log}".default = true; }
-      { "0.3.9".default = (f.log."0.3.9".default or true); }
-      { "0.3.9".use_std =
-        (f.log."0.3.9".use_std or false) ||
+      { "0.3.9"."use_std" =
+        (f.log."0.3.9"."use_std" or false) ||
         (f.log."0.3.9".default or false) ||
         (log."0.3.9"."default" or false); }
+      { "0.3.9".default = (f.log."0.3.9".default or true); }
     ];
   }) [
     (features_.log."${deps."log"."0.3.9"."log"}" deps)
@@ -1293,6 +1332,7 @@ rec {
   crates.log."0.4.6" = deps: { features?(features_.log."0.4.6" deps {}) }: buildRustCrate {
     crateName = "log";
     version = "0.4.6";
+    description = "A lightweight logging facade for Rust\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "1nd8dl9mvc9vd6fks5d4gsxaz990xi6rzlb8ymllshmwi153vngr";
     dependencies = mapFeatures features ([
@@ -1314,6 +1354,7 @@ rec {
   crates.memchr."0.1.11" = deps: { features?(features_.memchr."0.1.11" deps {}) }: buildRustCrate {
     crateName = "memchr";
     version = "0.1.11";
+    description = "Safe interface to memchr.";
     authors = [ "Andrew Gallant <jamslam@gmail.com>" "bluss" ];
     sha256 = "0x73jghamvxxq5fsw9wb0shk5m6qp3q6fsf0nibn0i6bbqkw91s8";
     dependencies = mapFeatures features ([
@@ -1334,6 +1375,7 @@ rec {
   crates.nix."0.6.0" = deps: { features?(features_.nix."0.6.0" deps {}) }: buildRustCrate {
     crateName = "nix";
     version = "0.6.0";
+    description = "Rust friendly bindings to *nix APIs";
     authors = [ "Carl Lerche <me@carllerche.com>" ];
     sha256 = "1bgh75y897isnxbw3vd79vns9h6q4d59p1cgv9c4laysyw6fkqwf";
     build = "build.rs";
@@ -1374,6 +1416,7 @@ rec {
   crates.nix."0.9.0" = deps: { features?(features_.nix."0.9.0" deps {}) }: buildRustCrate {
     crateName = "nix";
     version = "0.9.0";
+    description = "Rust friendly bindings to *nix APIs";
     authors = [ "The nix-rust Project Developers" ];
     sha256 = "00p63bphzwwn460rja5l2wcpgmv7ljf7illf6n95cppx63d180q0";
     dependencies = mapFeatures features ([
@@ -1403,6 +1446,7 @@ rec {
   crates.num_traits."0.1.43" = deps: { features?(features_.num_traits."0.1.43" deps {}) }: buildRustCrate {
     crateName = "num-traits";
     version = "0.1.43";
+    description = "Numeric traits for generic mathematics";
     authors = [ "The Rust Project Developers" ];
     sha256 = "1zdzx78vrcg3f39w94pqjs1mwxl1phyv7843hwgwkzggwcxhhf6s";
     dependencies = mapFeatures features ([
@@ -1425,6 +1469,7 @@ rec {
   crates.num_traits."0.2.6" = deps: { features?(features_.num_traits."0.2.6" deps {}) }: buildRustCrate {
     crateName = "num-traits";
     version = "0.2.6";
+    description = "Numeric traits for generic mathematics";
     authors = [ "The Rust Project Developers" ];
     sha256 = "1d20sil9n0wgznd1nycm3yjfj1mzyl41ambb7by1apxlyiil1azk";
     build = "build.rs";
@@ -1432,11 +1477,11 @@ rec {
   };
   features_.num_traits."0.2.6" = deps: f: updateFeatures f (rec {
     num_traits = fold recursiveUpdate {} [
-      { "0.2.6".default = (f.num_traits."0.2.6".default or true); }
-      { "0.2.6".std =
-        (f.num_traits."0.2.6".std or false) ||
+      { "0.2.6"."std" =
+        (f.num_traits."0.2.6"."std" or false) ||
         (f.num_traits."0.2.6".default or false) ||
         (num_traits."0.2.6"."default" or false); }
+      { "0.2.6".default = (f.num_traits."0.2.6".default or true); }
     ];
   }) [];
 
@@ -1447,6 +1492,7 @@ rec {
   crates.ordermap."0.3.5" = deps: { features?(features_.ordermap."0.3.5" deps {}) }: buildRustCrate {
     crateName = "ordermap";
     version = "0.3.5";
+    description = "A hash table with consistent order and fast iteration.";
     authors = [ "bluss" ];
     sha256 = "0b6vxfyh627yqm6war3392g1hhi4dbn49ibx2qv6mv490jdhv7d3";
     dependencies = mapFeatures features ([
@@ -1455,11 +1501,11 @@ rec {
   };
   features_.ordermap."0.3.5" = deps: f: updateFeatures f (rec {
     ordermap = fold recursiveUpdate {} [
-      { "0.3.5".default = (f.ordermap."0.3.5".default or true); }
-      { "0.3.5".serde =
-        (f.ordermap."0.3.5".serde or false) ||
+      { "0.3.5"."serde" =
+        (f.ordermap."0.3.5"."serde" or false) ||
         (f.ordermap."0.3.5".serde-1 or false) ||
         (ordermap."0.3.5"."serde-1" or false); }
+      { "0.3.5".default = (f.ordermap."0.3.5".default or true); }
     ];
   }) [];
 
@@ -1470,6 +1516,7 @@ rec {
   crates.petgraph."0.4.13" = deps: { features?(features_.petgraph."0.4.13" deps {}) }: buildRustCrate {
     crateName = "petgraph";
     version = "0.4.13";
+    description = "Graph data structure library. Provides graph types and graph algorithms.";
     authors = [ "bluss" "mitchmindtree" ];
     sha256 = "0a8k12b9vd0bndwqhafa853w186axdw05bv4kqjimyaz67428g1i";
     dependencies = mapFeatures features ([
@@ -1482,43 +1529,43 @@ rec {
     fixedbitset."${deps.petgraph."0.4.13".fixedbitset}".default = true;
     ordermap."${deps.petgraph."0.4.13".ordermap}".default = true;
     petgraph = fold recursiveUpdate {} [
-      { "0.4.13".default = (f.petgraph."0.4.13".default or true); }
-      { "0.4.13".generate =
-        (f.petgraph."0.4.13".generate or false) ||
+      { "0.4.13"."generate" =
+        (f.petgraph."0.4.13"."generate" or false) ||
         (f.petgraph."0.4.13".unstable or false) ||
         (petgraph."0.4.13"."unstable" or false); }
-      { "0.4.13".graphmap =
-        (f.petgraph."0.4.13".graphmap or false) ||
+      { "0.4.13"."graphmap" =
+        (f.petgraph."0.4.13"."graphmap" or false) ||
         (f.petgraph."0.4.13".all or false) ||
         (petgraph."0.4.13"."all" or false) ||
         (f.petgraph."0.4.13".default or false) ||
         (petgraph."0.4.13"."default" or false); }
-      { "0.4.13".ordermap =
-        (f.petgraph."0.4.13".ordermap or false) ||
+      { "0.4.13"."ordermap" =
+        (f.petgraph."0.4.13"."ordermap" or false) ||
         (f.petgraph."0.4.13".graphmap or false) ||
         (petgraph."0.4.13"."graphmap" or false); }
-      { "0.4.13".quickcheck =
-        (f.petgraph."0.4.13".quickcheck or false) ||
+      { "0.4.13"."quickcheck" =
+        (f.petgraph."0.4.13"."quickcheck" or false) ||
         (f.petgraph."0.4.13".all or false) ||
         (petgraph."0.4.13"."all" or false); }
-      { "0.4.13".serde =
-        (f.petgraph."0.4.13".serde or false) ||
+      { "0.4.13"."serde" =
+        (f.petgraph."0.4.13"."serde" or false) ||
         (f.petgraph."0.4.13".serde-1 or false) ||
         (petgraph."0.4.13"."serde-1" or false); }
-      { "0.4.13".serde_derive =
-        (f.petgraph."0.4.13".serde_derive or false) ||
+      { "0.4.13"."serde_derive" =
+        (f.petgraph."0.4.13"."serde_derive" or false) ||
         (f.petgraph."0.4.13".serde-1 or false) ||
         (petgraph."0.4.13"."serde-1" or false); }
-      { "0.4.13".stable_graph =
-        (f.petgraph."0.4.13".stable_graph or false) ||
+      { "0.4.13"."stable_graph" =
+        (f.petgraph."0.4.13"."stable_graph" or false) ||
         (f.petgraph."0.4.13".all or false) ||
         (petgraph."0.4.13"."all" or false) ||
         (f.petgraph."0.4.13".default or false) ||
         (petgraph."0.4.13"."default" or false); }
-      { "0.4.13".unstable =
-        (f.petgraph."0.4.13".unstable or false) ||
+      { "0.4.13"."unstable" =
+        (f.petgraph."0.4.13"."unstable" or false) ||
         (f.petgraph."0.4.13".all or false) ||
         (petgraph."0.4.13"."all" or false); }
+      { "0.4.13".default = (f.petgraph."0.4.13".default or true); }
     ];
   }) [
     (features_.fixedbitset."${deps."petgraph"."0.4.13"."fixedbitset"}" deps)
@@ -1532,6 +1579,7 @@ rec {
   crates.phf."0.7.23" = deps: { features?(features_.phf."0.7.23" deps {}) }: buildRustCrate {
     crateName = "phf";
     version = "0.7.23";
+    description = "Runtime support for perfect hash function data structures";
     authors = [ "Steven Fackler <sfackler@gmail.com>" ];
     sha256 = "0annmaf9mmm12g2cdwpip32p674pmsf6xpiwa27mz3glmz73y8aq";
     libPath = "src/lib.rs";
@@ -1564,6 +1612,7 @@ rec {
   crates.phf_codegen."0.7.23" = deps: { features?(features_.phf_codegen."0.7.23" deps {}) }: buildRustCrate {
     crateName = "phf_codegen";
     version = "0.7.23";
+    description = "Codegen library for PHF types";
     authors = [ "Steven Fackler <sfackler@gmail.com>" ];
     sha256 = "0k5ly0qykw56fxd19iy236wzghqdxq9zxnzcg8nm22cfzw4a35n0";
     dependencies = mapFeatures features ([
@@ -1587,6 +1636,7 @@ rec {
   crates.phf_generator."0.7.23" = deps: { features?(features_.phf_generator."0.7.23" deps {}) }: buildRustCrate {
     crateName = "phf_generator";
     version = "0.7.23";
+    description = "PHF generation logic";
     authors = [ "Steven Fackler <sfackler@gmail.com>" ];
     sha256 = "106cd0bx3jf7mf2gaa8nx62c1las1w95c5gwsd4yqm5lj2rj4mza";
     dependencies = mapFeatures features ([
@@ -1610,6 +1660,7 @@ rec {
   crates.phf_shared."0.7.23" = deps: { features?(features_.phf_shared."0.7.23" deps {}) }: buildRustCrate {
     crateName = "phf_shared";
     version = "0.7.23";
+    description = "Support code shared by PHF libraries";
     authors = [ "Steven Fackler <sfackler@gmail.com>" ];
     sha256 = "04gzsq9vg9j8cr39hpkddxb0yqjdknvcpnylw112rqamy7ml4fy1";
     libPath = "src/lib.rs";
@@ -1632,6 +1683,7 @@ rec {
   crates.pkg_config."0.3.14" = deps: { features?(features_.pkg_config."0.3.14" deps {}) }: buildRustCrate {
     crateName = "pkg-config";
     version = "0.3.14";
+    description = "A library to run the pkg-config system tool at build time in order to be used in\nCargo build scripts.\n";
     authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
     sha256 = "0207fsarrm412j0dh87lfcas72n8mxar7q3mgflsbsrqnb140sv6";
   };
@@ -1646,6 +1698,7 @@ rec {
   crates.rand."0.3.22" = deps: { features?(features_.rand."0.3.22" deps {}) }: buildRustCrate {
     crateName = "rand";
     version = "0.3.22";
+    description = "Random number generators and other randomness functionality.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "0wrj12acx7l4hr7ag3nz8b50yhp8ancyq988bzmnnsxln67rsys0";
     dependencies = mapFeatures features ([
@@ -1662,11 +1715,11 @@ rec {
     libc."${deps.rand."0.3.22".libc}".default = true;
     rand = fold recursiveUpdate {} [
       { "${deps.rand."0.3.22".rand}".default = true; }
-      { "0.3.22".default = (f.rand."0.3.22".default or true); }
-      { "0.3.22".i128_support =
-        (f.rand."0.3.22".i128_support or false) ||
+      { "0.3.22"."i128_support" =
+        (f.rand."0.3.22"."i128_support" or false) ||
         (f.rand."0.3.22".nightly or false) ||
         (rand."0.3.22"."nightly" or false); }
+      { "0.3.22".default = (f.rand."0.3.22".default or true); }
     ];
   }) [
     (features_.libc."${deps."rand"."0.3.22"."libc"}" deps)
@@ -1681,6 +1734,7 @@ rec {
   crates.rand."0.4.3" = deps: { features?(features_.rand."0.4.3" deps {}) }: buildRustCrate {
     crateName = "rand";
     version = "0.4.3";
+    description = "Random number generators and other randomness functionality.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "1644wri45l147822xy7dgdm4k7myxzs66cb795ga0x7dan11ci4f";
     dependencies = (if kernel == "fuchsia" then mapFeatures features ([
@@ -1698,19 +1752,19 @@ rec {
     fuchsia_zircon."${deps.rand."0.4.3".fuchsia_zircon}".default = true;
     libc."${deps.rand."0.4.3".libc}".default = true;
     rand = fold recursiveUpdate {} [
-      { "0.4.3".default = (f.rand."0.4.3".default or true); }
-      { "0.4.3".i128_support =
-        (f.rand."0.4.3".i128_support or false) ||
+      { "0.4.3"."i128_support" =
+        (f.rand."0.4.3"."i128_support" or false) ||
         (f.rand."0.4.3".nightly or false) ||
         (rand."0.4.3"."nightly" or false); }
-      { "0.4.3".libc =
-        (f.rand."0.4.3".libc or false) ||
+      { "0.4.3"."libc" =
+        (f.rand."0.4.3"."libc" or false) ||
         (f.rand."0.4.3".std or false) ||
         (rand."0.4.3"."std" or false); }
-      { "0.4.3".std =
-        (f.rand."0.4.3".std or false) ||
+      { "0.4.3"."std" =
+        (f.rand."0.4.3"."std" or false) ||
         (f.rand."0.4.3".default or false) ||
         (rand."0.4.3"."default" or false); }
+      { "0.4.3".default = (f.rand."0.4.3".default or true); }
     ];
     winapi = fold recursiveUpdate {} [
       { "${deps.rand."0.4.3".winapi}"."minwindef" = true; }
@@ -1732,6 +1786,7 @@ rec {
   crates.rand."0.5.5" = deps: { features?(features_.rand."0.5.5" deps {}) }: buildRustCrate {
     crateName = "rand";
     version = "0.5.5";
+    description = "Random number generators and other randomness functionality.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "0d7pnsh57qxhz1ghrzk113ddkn13kf2g758ffnbxq4nhwjfzhlc9";
     dependencies = mapFeatures features ([
@@ -1758,43 +1813,43 @@ rec {
     fuchsia_zircon."${deps.rand."0.5.5".fuchsia_zircon}".default = true;
     libc."${deps.rand."0.5.5".libc}".default = true;
     rand = fold recursiveUpdate {} [
-      { "0.5.5".alloc =
-        (f.rand."0.5.5".alloc or false) ||
+      { "0.5.5"."alloc" =
+        (f.rand."0.5.5"."alloc" or false) ||
         (f.rand."0.5.5".std or false) ||
         (rand."0.5.5"."std" or false); }
-      { "0.5.5".cloudabi =
-        (f.rand."0.5.5".cloudabi or false) ||
+      { "0.5.5"."cloudabi" =
+        (f.rand."0.5.5"."cloudabi" or false) ||
         (f.rand."0.5.5".std or false) ||
         (rand."0.5.5"."std" or false); }
-      { "0.5.5".default = (f.rand."0.5.5".default or true); }
-      { "0.5.5".fuchsia-zircon =
-        (f.rand."0.5.5".fuchsia-zircon or false) ||
+      { "0.5.5"."fuchsia-zircon" =
+        (f.rand."0.5.5"."fuchsia-zircon" or false) ||
         (f.rand."0.5.5".std or false) ||
         (rand."0.5.5"."std" or false); }
-      { "0.5.5".i128_support =
-        (f.rand."0.5.5".i128_support or false) ||
+      { "0.5.5"."i128_support" =
+        (f.rand."0.5.5"."i128_support" or false) ||
         (f.rand."0.5.5".nightly or false) ||
         (rand."0.5.5"."nightly" or false); }
-      { "0.5.5".libc =
-        (f.rand."0.5.5".libc or false) ||
+      { "0.5.5"."libc" =
+        (f.rand."0.5.5"."libc" or false) ||
         (f.rand."0.5.5".std or false) ||
         (rand."0.5.5"."std" or false); }
-      { "0.5.5".serde =
-        (f.rand."0.5.5".serde or false) ||
+      { "0.5.5"."serde" =
+        (f.rand."0.5.5"."serde" or false) ||
         (f.rand."0.5.5".serde1 or false) ||
         (rand."0.5.5"."serde1" or false); }
-      { "0.5.5".serde_derive =
-        (f.rand."0.5.5".serde_derive or false) ||
+      { "0.5.5"."serde_derive" =
+        (f.rand."0.5.5"."serde_derive" or false) ||
         (f.rand."0.5.5".serde1 or false) ||
         (rand."0.5.5"."serde1" or false); }
-      { "0.5.5".std =
-        (f.rand."0.5.5".std or false) ||
+      { "0.5.5"."std" =
+        (f.rand."0.5.5"."std" or false) ||
         (f.rand."0.5.5".default or false) ||
         (rand."0.5.5"."default" or false); }
-      { "0.5.5".winapi =
-        (f.rand."0.5.5".winapi or false) ||
+      { "0.5.5"."winapi" =
+        (f.rand."0.5.5"."winapi" or false) ||
         (f.rand."0.5.5".std or false) ||
         (rand."0.5.5"."std" or false); }
+      { "0.5.5".default = (f.rand."0.5.5".default or true); }
     ];
     rand_core = fold recursiveUpdate {} [
       { "${deps.rand."0.5.5".rand_core}"."alloc" =
@@ -1833,6 +1888,7 @@ rec {
   crates.rand_core."0.2.2" = deps: { features?(features_.rand_core."0.2.2" deps {}) }: buildRustCrate {
     crateName = "rand_core";
     version = "0.2.2";
+    description = "Core random number generator traits and tools for implementation.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "1cxnaxmsirz2wxsajsjkd1wk6lqfqbcprqkha4bq3didznrl22sc";
     dependencies = mapFeatures features ([
@@ -1868,6 +1924,7 @@ rec {
   crates.rand_core."0.3.0" = deps: { features?(features_.rand_core."0.3.0" deps {}) }: buildRustCrate {
     crateName = "rand_core";
     version = "0.3.0";
+    description = "Core random number generator traits and tools for implementation.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "1vafw316apjys9va3j987s02djhqp7y21v671v3ix0p5j9bjq339";
     dependencies = mapFeatures features ([
@@ -1876,23 +1933,23 @@ rec {
   };
   features_.rand_core."0.3.0" = deps: f: updateFeatures f (rec {
     rand_core = fold recursiveUpdate {} [
-      { "0.3.0".alloc =
-        (f.rand_core."0.3.0".alloc or false) ||
+      { "0.3.0"."alloc" =
+        (f.rand_core."0.3.0"."alloc" or false) ||
         (f.rand_core."0.3.0".std or false) ||
         (rand_core."0.3.0"."std" or false); }
-      { "0.3.0".default = (f.rand_core."0.3.0".default or true); }
-      { "0.3.0".serde =
-        (f.rand_core."0.3.0".serde or false) ||
+      { "0.3.0"."serde" =
+        (f.rand_core."0.3.0"."serde" or false) ||
         (f.rand_core."0.3.0".serde1 or false) ||
         (rand_core."0.3.0"."serde1" or false); }
-      { "0.3.0".serde_derive =
-        (f.rand_core."0.3.0".serde_derive or false) ||
+      { "0.3.0"."serde_derive" =
+        (f.rand_core."0.3.0"."serde_derive" or false) ||
         (f.rand_core."0.3.0".serde1 or false) ||
         (rand_core."0.3.0"."serde1" or false); }
-      { "0.3.0".std =
-        (f.rand_core."0.3.0".std or false) ||
+      { "0.3.0"."std" =
+        (f.rand_core."0.3.0"."std" or false) ||
         (f.rand_core."0.3.0".default or false) ||
         (rand_core."0.3.0"."default" or false); }
+      { "0.3.0".default = (f.rand_core."0.3.0".default or true); }
     ];
   }) [];
 
@@ -1903,6 +1960,7 @@ rec {
   crates.regex."0.1.80" = deps: { features?(features_.regex."0.1.80" deps {}) }: buildRustCrate {
     crateName = "regex";
     version = "0.1.80";
+    description = "An implementation of regular expressions for Rust. This implementation uses\nfinite automata and guarantees linear time matching on all inputs.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "0y4s8ghhx6sgzb35irwivm3w0l2hhqhmdcd2px9hirqnkagal9l6";
     dependencies = mapFeatures features ([
@@ -1918,11 +1976,11 @@ rec {
     aho_corasick."${deps.regex."0.1.80".aho_corasick}".default = true;
     memchr."${deps.regex."0.1.80".memchr}".default = true;
     regex = fold recursiveUpdate {} [
-      { "0.1.80".default = (f.regex."0.1.80".default or true); }
-      { "0.1.80".simd =
-        (f.regex."0.1.80".simd or false) ||
+      { "0.1.80"."simd" =
+        (f.regex."0.1.80"."simd" or false) ||
         (f.regex."0.1.80".simd-accel or false) ||
         (regex."0.1.80"."simd-accel" or false); }
+      { "0.1.80".default = (f.regex."0.1.80".default or true); }
     ];
     regex_syntax."${deps.regex."0.1.80".regex_syntax}".default = true;
     thread_local."${deps.regex."0.1.80".thread_local}".default = true;
@@ -1942,6 +2000,7 @@ rec {
   crates.regex_syntax."0.3.9" = deps: { features?(features_.regex_syntax."0.3.9" deps {}) }: buildRustCrate {
     crateName = "regex-syntax";
     version = "0.3.9";
+    description = "A regular expression parser.";
     authors = [ "The Rust Project Developers" ];
     sha256 = "1mzhphkbwppwd1zam2jkgjk550cqgf6506i87bw2yzrvcsraiw7m";
   };
@@ -1956,6 +2015,7 @@ rec {
   crates.rlua."0.9.7" = deps: { features?(features_.rlua."0.9.7" deps {}) }: buildRustCrate {
     crateName = "rlua";
     version = "0.9.7";
+    description = "High level bindings to Lua 5.3";
     authors = [ "kyren <catherine@chucklefish.org>" ];
     sha256 = "1671b5ga54aq49sqx69hvnjr732hf9jpqwswwxgpcqq8q05mfzgp";
     dependencies = mapFeatures features ([
@@ -1971,15 +2031,15 @@ rec {
     gcc."${deps.rlua."0.9.7".gcc}".default = true;
     libc."${deps.rlua."0.9.7".libc}".default = true;
     rlua = fold recursiveUpdate {} [
-      { "0.9.7".builtin-lua =
-        (f.rlua."0.9.7".builtin-lua or false) ||
+      { "0.9.7"."builtin-lua" =
+        (f.rlua."0.9.7"."builtin-lua" or false) ||
         (f.rlua."0.9.7".default or false) ||
         (rlua."0.9.7"."default" or false); }
-      { "0.9.7".default = (f.rlua."0.9.7".default or true); }
-      { "0.9.7".gcc =
-        (f.rlua."0.9.7".gcc or false) ||
+      { "0.9.7"."gcc" =
+        (f.rlua."0.9.7"."gcc" or false) ||
         (f.rlua."0.9.7".builtin-lua or false) ||
         (rlua."0.9.7"."builtin-lua" or false); }
+      { "0.9.7".default = (f.rlua."0.9.7".default or true); }
     ];
   }) [
     (features_.libc."${deps."rlua"."0.9.7"."libc"}" deps)
@@ -1993,6 +2053,7 @@ rec {
   crates.rustc_serialize."0.3.24" = deps: { features?(features_.rustc_serialize."0.3.24" deps {}) }: buildRustCrate {
     crateName = "rustc-serialize";
     version = "0.3.24";
+    description = "Generic serialization/deserialization support corresponding to the\n`derive(RustcEncodable, RustcDecodable)` mode in the compiler. Also includes\nsupport for hex, base64, and json encoding and decoding.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "0rfk6p66mqkd3g36l0ddlv2rvnp1mp3lrq5frq9zz5cbnz5pmmxn";
   };
@@ -2007,6 +2068,7 @@ rec {
   crates.rustc_version."0.1.7" = deps: { features?(features_.rustc_version."0.1.7" deps {}) }: buildRustCrate {
     crateName = "rustc_version";
     version = "0.1.7";
+    description = "A library for querying the version of a installed rustc compiler";
     authors = [ "Marvin Löbel <loebel.marvin@gmail.com>" ];
     sha256 = "0plm9pbyvcwfibd0kbhzil9xmr1bvqi8fgwlfw0x4vali8s6s99p";
     dependencies = mapFeatures features ([
@@ -2027,6 +2089,7 @@ rec {
   crates.rustwlc."0.7.0" = deps: { features?(features_.rustwlc."0.7.0" deps {}) }: buildRustCrate {
     crateName = "rustwlc";
     version = "0.7.0";
+    description = "wlc Wayland library bindings for Rust";
     authors = [ "Snirk Immington <snirk.immington@gmail.com>" "Timidger <apragmaticplace@gmail.com>" ];
     sha256 = "0gqi9pdw74al33ja25h33q68vnfklj3gpjgkiqqbr3gflgli5h1i";
     build = "build.rs";
@@ -2041,11 +2104,11 @@ rec {
     bitflags."${deps.rustwlc."0.7.0".bitflags}".default = true;
     libc."${deps.rustwlc."0.7.0".libc}".default = true;
     rustwlc = fold recursiveUpdate {} [
-      { "0.7.0".default = (f.rustwlc."0.7.0".default or true); }
-      { "0.7.0".wayland-sys =
-        (f.rustwlc."0.7.0".wayland-sys or false) ||
+      { "0.7.0"."wayland-sys" =
+        (f.rustwlc."0.7.0"."wayland-sys" or false) ||
         (f.rustwlc."0.7.0".wlc-wayland or false) ||
         (rustwlc."0.7.0"."wlc-wayland" or false); }
+      { "0.7.0".default = (f.rustwlc."0.7.0".default or true); }
     ];
     wayland_sys = fold recursiveUpdate {} [
       { "${deps.rustwlc."0.7.0".wayland_sys}"."server" = true; }
@@ -2064,6 +2127,7 @@ rec {
   crates.semver."0.1.20" = deps: { features?(features_.semver."0.1.20" deps {}) }: buildRustCrate {
     crateName = "semver";
     version = "0.1.20";
+    description = "Semantic version parsing and comparison.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "05cdig0071hls2k8lxbqmyqpl0zjmc53i2d43mwzps033b8njh4n";
   };
@@ -2078,6 +2142,7 @@ rec {
   crates.serde."0.9.15" = deps: { features?(features_.serde."0.9.15" deps {}) }: buildRustCrate {
     crateName = "serde";
     version = "0.9.15";
+    description = "A generic serialization/deserialization framework";
     authors = [ "Erick Tryzelaar <erick.tryzelaar@gmail.com>" ];
     sha256 = "0rlflkc57kvy69hnhj4arfsj7ic4hpihxsb00zg5lkdxfj5qjx9b";
     dependencies = mapFeatures features ([
@@ -2086,29 +2151,29 @@ rec {
   };
   features_.serde."0.9.15" = deps: f: updateFeatures f (rec {
     serde = fold recursiveUpdate {} [
-      { "0.9.15".alloc =
-        (f.serde."0.9.15".alloc or false) ||
+      { "0.9.15"."alloc" =
+        (f.serde."0.9.15"."alloc" or false) ||
         (f.serde."0.9.15".collections or false) ||
         (serde."0.9.15"."collections" or false); }
-      { "0.9.15".default = (f.serde."0.9.15".default or true); }
-      { "0.9.15".serde_derive =
-        (f.serde."0.9.15".serde_derive or false) ||
+      { "0.9.15"."serde_derive" =
+        (f.serde."0.9.15"."serde_derive" or false) ||
         (f.serde."0.9.15".derive or false) ||
         (serde."0.9.15"."derive" or false) ||
         (f.serde."0.9.15".playground or false) ||
         (serde."0.9.15"."playground" or false); }
-      { "0.9.15".std =
-        (f.serde."0.9.15".std or false) ||
+      { "0.9.15"."std" =
+        (f.serde."0.9.15"."std" or false) ||
         (f.serde."0.9.15".default or false) ||
         (serde."0.9.15"."default" or false) ||
         (f.serde."0.9.15".unstable-testing or false) ||
         (serde."0.9.15"."unstable-testing" or false); }
-      { "0.9.15".unstable =
-        (f.serde."0.9.15".unstable or false) ||
+      { "0.9.15"."unstable" =
+        (f.serde."0.9.15"."unstable" or false) ||
         (f.serde."0.9.15".alloc or false) ||
         (serde."0.9.15"."alloc" or false) ||
         (f.serde."0.9.15".unstable-testing or false) ||
         (serde."0.9.15"."unstable-testing" or false); }
+      { "0.9.15".default = (f.serde."0.9.15".default or true); }
     ];
   }) [];
 
@@ -2119,6 +2184,7 @@ rec {
   crates.serde_json."0.9.10" = deps: { features?(features_.serde_json."0.9.10" deps {}) }: buildRustCrate {
     crateName = "serde_json";
     version = "0.9.10";
+    description = "A JSON serialization file format";
     authors = [ "Erick Tryzelaar <erick.tryzelaar@gmail.com>" ];
     sha256 = "0g6bxlfnvf2miicnsizyrxm686rfval6gbss1i2qcna8msfwc005";
     dependencies = mapFeatures features ([
@@ -2135,11 +2201,11 @@ rec {
     num_traits."${deps.serde_json."0.9.10".num_traits}".default = true;
     serde."${deps.serde_json."0.9.10".serde}".default = true;
     serde_json = fold recursiveUpdate {} [
-      { "0.9.10".default = (f.serde_json."0.9.10".default or true); }
-      { "0.9.10".linked-hash-map =
-        (f.serde_json."0.9.10".linked-hash-map or false) ||
+      { "0.9.10"."linked-hash-map" =
+        (f.serde_json."0.9.10"."linked-hash-map" or false) ||
         (f.serde_json."0.9.10".preserve_order or false) ||
         (serde_json."0.9.10"."preserve_order" or false); }
+      { "0.9.10".default = (f.serde_json."0.9.10".default or true); }
     ];
   }) [
     (features_.dtoa."${deps."serde_json"."0.9.10"."dtoa"}" deps)
@@ -2155,6 +2221,7 @@ rec {
   crates.siphasher."0.2.3" = deps: { features?(features_.siphasher."0.2.3" deps {}) }: buildRustCrate {
     crateName = "siphasher";
     version = "0.2.3";
+    description = "SipHash functions from rust-core < 1.13";
     authors = [ "Frank Denis <github@pureftpd.org>" ];
     sha256 = "1ganj1grxqnkvv4ds3vby039bm999jrr58nfq2x3kjhzkw2bnqkw";
   };
@@ -2169,6 +2236,7 @@ rec {
   crates.target_build_utils."0.3.1" = deps: { features?(features_.target_build_utils."0.3.1" deps {}) }: buildRustCrate {
     crateName = "target_build_utils";
     version = "0.3.1";
+    description = "DEPRECATED: Use Cargo environment variables `CARGO_CFG_TARGET_*`";
     authors = [ "Simonas Kazlauskas <target_build_utils@kazlauskas.me>" ];
     sha256 = "1b450nyxlbgicp2p45mhxiv6yv0z7s4iw01lsaqh3v7b4bm53flj";
     build = "build.rs";
@@ -2187,11 +2255,11 @@ rec {
     phf_codegen."${deps.target_build_utils."0.3.1".phf_codegen}".default = true;
     serde_json."${deps.target_build_utils."0.3.1".serde_json}".default = true;
     target_build_utils = fold recursiveUpdate {} [
-      { "0.3.1".default = (f.target_build_utils."0.3.1".default or true); }
-      { "0.3.1".serde_json =
-        (f.target_build_utils."0.3.1".serde_json or false) ||
+      { "0.3.1"."serde_json" =
+        (f.target_build_utils."0.3.1"."serde_json" or false) ||
         (f.target_build_utils."0.3.1".default or false) ||
         (target_build_utils."0.3.1"."default" or false); }
+      { "0.3.1".default = (f.target_build_utils."0.3.1".default or true); }
     ];
   }) [
     (features_.phf."${deps."target_build_utils"."0.3.1"."phf"}" deps)
@@ -2206,6 +2274,7 @@ rec {
   crates.thread_id."2.0.0" = deps: { features?(features_.thread_id."2.0.0" deps {}) }: buildRustCrate {
     crateName = "thread-id";
     version = "2.0.0";
+    description = "Get a unique thread ID";
     authors = [ "Ruud van Asseldonk <dev@veniogames.com>" ];
     sha256 = "06i3c8ckn97i5rp16civ2vpqbknlkx66dkrl070iw60nawi0kjc3";
     dependencies = mapFeatures features ([
@@ -2229,6 +2298,7 @@ rec {
   crates.thread_local."0.2.7" = deps: { features?(features_.thread_local."0.2.7" deps {}) }: buildRustCrate {
     crateName = "thread_local";
     version = "0.2.7";
+    description = "Per-object thread-local storage";
     authors = [ "Amanieu d'Antras <amanieu@gmail.com>" ];
     sha256 = "19p0zrs24rdwjvpi10jig5ms3sxj00pv8shkr9cpddri8cdghqp7";
     dependencies = mapFeatures features ([
@@ -2249,6 +2319,7 @@ rec {
   crates.token_store."0.1.2" = deps: { features?(features_.token_store."0.1.2" deps {}) }: buildRustCrate {
     crateName = "token_store";
     version = "0.1.2";
+    description = "A token-based store for arbitrary values";
     authors = [ "Victor Berger <victor.berger@m4x.org>" ];
     sha256 = "1v7acraqyh6iibg87pwkxm41v783sminxm5k9f4ndra7r0vq4zvq";
   };
@@ -2263,6 +2334,7 @@ rec {
   crates.unicode_width."0.1.5" = deps: { features?(features_.unicode_width."0.1.5" deps {}) }: buildRustCrate {
     crateName = "unicode-width";
     version = "0.1.5";
+    description = "Determine displayed width of `char` and `str` types\naccording to Unicode Standard Annex #11 rules.\n";
     authors = [ "kwantam <kwantam@gmail.com>" ];
     sha256 = "0886lc2aymwgy0lhavwn6s48ik3c61ykzzd3za6prgnw51j7bi4w";
     features = mkFeatures (features."unicode_width"."0.1.5" or {});
@@ -2278,6 +2350,7 @@ rec {
   crates.utf8_ranges."0.1.3" = deps: { features?(features_.utf8_ranges."0.1.3" deps {}) }: buildRustCrate {
     crateName = "utf8-ranges";
     version = "0.1.3";
+    description = "Convert ranges of Unicode codepoints to UTF-8 byte ranges.";
     authors = [ "Andrew Gallant <jamslam@gmail.com>" ];
     sha256 = "1cj548a91a93j8375p78qikaiam548xh84cb0ck8y119adbmsvbp";
   };
@@ -2292,6 +2365,7 @@ rec {
   crates.uuid."0.3.1" = deps: { features?(features_.uuid."0.3.1" deps {}) }: buildRustCrate {
     crateName = "uuid";
     version = "0.3.1";
+    description = "A library to generate and parse UUIDs.\n";
     authors = [ "The Rust Project Developers" ];
     sha256 = "16ak1c84dfkd8h33cvkxrkvc30k7b0bhrnza8ni2c0jsx85fpbip";
     dependencies = mapFeatures features ([
@@ -2304,15 +2378,15 @@ rec {
     rand."${deps.uuid."0.3.1".rand}".default = true;
     rustc_serialize."${deps.uuid."0.3.1".rustc_serialize}".default = true;
     uuid = fold recursiveUpdate {} [
-      { "0.3.1".default = (f.uuid."0.3.1".default or true); }
-      { "0.3.1".rand =
-        (f.uuid."0.3.1".rand or false) ||
+      { "0.3.1"."rand" =
+        (f.uuid."0.3.1"."rand" or false) ||
         (f.uuid."0.3.1".v4 or false) ||
         (uuid."0.3.1"."v4" or false); }
-      { "0.3.1".sha1 =
-        (f.uuid."0.3.1".sha1 or false) ||
+      { "0.3.1"."sha1" =
+        (f.uuid."0.3.1"."sha1" or false) ||
         (f.uuid."0.3.1".v5 or false) ||
         (uuid."0.3.1"."v5" or false); }
+      { "0.3.1".default = (f.uuid."0.3.1".default or true); }
     ];
   }) [
     (features_.rand."${deps."uuid"."0.3.1"."rand"}" deps)
@@ -2326,17 +2400,18 @@ rec {
   crates.void."1.0.2" = deps: { features?(features_.void."1.0.2" deps {}) }: buildRustCrate {
     crateName = "void";
     version = "1.0.2";
+    description = "The uninhabited void type for use in statically impossible cases.";
     authors = [ "Jonathan Reem <jonathan.reem@gmail.com>" ];
     sha256 = "0h1dm0dx8dhf56a83k68mijyxigqhizpskwxfdrs1drwv2cdclv3";
     features = mkFeatures (features."void"."1.0.2" or {});
   };
   features_.void."1.0.2" = deps: f: updateFeatures f (rec {
     void = fold recursiveUpdate {} [
-      { "1.0.2".default = (f.void."1.0.2".default or true); }
-      { "1.0.2".std =
-        (f.void."1.0.2".std or false) ||
+      { "1.0.2"."std" =
+        (f.void."1.0.2"."std" or false) ||
         (f.void."1.0.2".default or false) ||
         (void."1.0.2"."default" or false); }
+      { "1.0.2".default = (f.void."1.0.2".default or true); }
     ];
   }) [];
 
@@ -2347,6 +2422,7 @@ rec {
   crates.way_cooler."0.8.1" = deps: { features?(features_.way_cooler."0.8.1" deps {}) }: buildRustCrate {
     crateName = "way-cooler";
     version = "0.8.1";
+    description = "Customizeable Wayland compositor written in Rust";
     authors = [ "Snirk Immington <snirk.immington@gmail.com>" "Timidger <apragmaticplace@gmail.com>" ];
     sha256 = "01cp5z0qf522d7cvsr9gfp7f4hkphmp38hv70dsf9lvcnp6p1qkc";
     build = "build.rs";
@@ -2357,7 +2433,7 @@ rec {
       (crates."dbus"."${deps."way_cooler"."0.8.1"."dbus"}" deps)
       (crates."dbus_macros"."${deps."way_cooler"."0.8.1"."dbus_macros"}" deps)
       (crates."env_logger"."${deps."way_cooler"."0.8.1"."env_logger"}" deps)
-      (crates."gdk-pixbuf"."${deps."way_cooler"."0.8.1"."gdk-pixbuf"}" deps)
+      (crates."gdk_pixbuf"."${deps."way_cooler"."0.8.1"."gdk_pixbuf"}" deps)
       (crates."getopts"."${deps."way_cooler"."0.8.1"."getopts"}" deps)
       (crates."glib"."${deps."way_cooler"."0.8.1"."glib"}" deps)
       (crates."json_macro"."${deps."way_cooler"."0.8.1"."json_macro"}" deps)
@@ -2386,7 +2462,7 @@ rec {
     dbus."${deps.way_cooler."0.8.1".dbus}".default = true;
     dbus_macros."${deps.way_cooler."0.8.1".dbus_macros}".default = true;
     env_logger."${deps.way_cooler."0.8.1".env_logger}".default = true;
-    gdk-pixbuf."${deps.way_cooler."0.8.1".gdk-pixbuf}".default = true;
+    gdk_pixbuf."${deps.way_cooler."0.8.1".gdk_pixbuf}".default = true;
     getopts."${deps.way_cooler."0.8.1".getopts}".default = true;
     glib."${deps.way_cooler."0.8.1".glib}".default = true;
     json_macro."${deps.way_cooler."0.8.1".json_macro}".default = true;
@@ -2434,7 +2510,7 @@ rec {
     (features_.dbus."${deps."way_cooler"."0.8.1"."dbus"}" deps)
     (features_.dbus_macros."${deps."way_cooler"."0.8.1"."dbus_macros"}" deps)
     (features_.env_logger."${deps."way_cooler"."0.8.1"."env_logger"}" deps)
-    (features_.gdk-pixbuf."${deps."way_cooler"."0.8.1"."gdk-pixbuf"}" deps)
+    (features_.gdk_pixbuf."${deps."way_cooler"."0.8.1"."gdk_pixbuf"}" deps)
     (features_.getopts."${deps."way_cooler"."0.8.1"."getopts"}" deps)
     (features_.glib."${deps."way_cooler"."0.8.1"."glib"}" deps)
     (features_.json_macro."${deps."way_cooler"."0.8.1"."json_macro"}" deps)
@@ -2459,6 +2535,7 @@ rec {
   crates.wayland_scanner."0.12.5" = deps: { features?(features_.wayland_scanner."0.12.5" deps {}) }: buildRustCrate {
     crateName = "wayland-scanner";
     version = "0.12.5";
+    description = "Wayland Scanner for generating rust APIs from XML wayland protocol files. Intented for use with wayland-sys. You should only need this crate if you are working on custom wayland protocol extensions. Look at the crate wayland-client for usable bindings.";
     authors = [ "Victor Berger <victor.berger@m4x.org>" ];
     sha256 = "1s0fsc3pff0fxvzqsy8n018smwacih9ix8ww0yf969aa0vak15dz";
     dependencies = mapFeatures features ([
@@ -2479,6 +2556,7 @@ rec {
   crates.wayland_server."0.12.5" = deps: { features?(features_.wayland_server."0.12.5" deps {}) }: buildRustCrate {
     crateName = "wayland-server";
     version = "0.12.5";
+    description = "Bindings to the standard C implementation of the wayland protocol, server side.";
     authors = [ "Victor Berger <victor.berger@m4x.org>" ];
     sha256 = "17g0m9afcmi24ylirw4l8i70s5849x7m4b5nxk9k13s5pkza68ag";
     build = "build.rs";
@@ -2526,6 +2604,7 @@ rec {
   crates.wayland_sys."0.6.0" = deps: { features?(features_.wayland_sys."0.6.0" deps {}) }: buildRustCrate {
     crateName = "wayland-sys";
     version = "0.6.0";
+    description = "FFI bindings to the various libwayland-*.so libraries. You should only need this crate if you are working on custom wayland protocol extensions. Look at the crate wayland-client for usable bindings.";
     authors = [ "Victor Berger <victor.berger@m4x.org>" ];
     sha256 = "0m6db0kld2d4xv4ai9kxlqrh362hwi0030b4zbss0sfha1hx5mfl";
     dependencies = mapFeatures features ([
@@ -2544,15 +2623,15 @@ rec {
     ];
     libc."${deps.wayland_sys."0.6.0".libc}".default = true;
     wayland_sys = fold recursiveUpdate {} [
-      { "0.6.0".default = (f.wayland_sys."0.6.0".default or true); }
-      { "0.6.0".lazy_static =
-        (f.wayland_sys."0.6.0".lazy_static or false) ||
+      { "0.6.0"."lazy_static" =
+        (f.wayland_sys."0.6.0"."lazy_static" or false) ||
         (f.wayland_sys."0.6.0".dlopen or false) ||
         (wayland_sys."0.6.0"."dlopen" or false); }
-      { "0.6.0".libc =
-        (f.wayland_sys."0.6.0".libc or false) ||
+      { "0.6.0"."libc" =
+        (f.wayland_sys."0.6.0"."libc" or false) ||
         (f.wayland_sys."0.6.0".server or false) ||
         (wayland_sys."0.6.0"."server" or false); }
+      { "0.6.0".default = (f.wayland_sys."0.6.0".default or true); }
     ];
   }) [
     (features_.dlib."${deps."wayland_sys"."0.6.0"."dlib"}" deps)
@@ -2566,6 +2645,7 @@ rec {
   crates.wayland_sys."0.9.10" = deps: { features?(features_.wayland_sys."0.9.10" deps {}) }: buildRustCrate {
     crateName = "wayland-sys";
     version = "0.9.10";
+    description = "FFI bindings to the various libwayland-*.so libraries. You should only need this crate if you are working on custom wayland protocol extensions. Look at the crate wayland-client for usable bindings.";
     authors = [ "Victor Berger <victor.berger@m4x.org>" ];
     sha256 = "011q7lfii222whvif39asvryl1sf3rc1fxp8qs8gh84kr4mna0k8";
     dependencies = mapFeatures features ([
@@ -2586,15 +2666,15 @@ rec {
     lazy_static."${deps.wayland_sys."0.9.10".lazy_static}".default = true;
     libc."${deps.wayland_sys."0.9.10".libc}".default = true;
     wayland_sys = fold recursiveUpdate {} [
-      { "0.9.10".default = (f.wayland_sys."0.9.10".default or true); }
-      { "0.9.10".lazy_static =
-        (f.wayland_sys."0.9.10".lazy_static or false) ||
+      { "0.9.10"."lazy_static" =
+        (f.wayland_sys."0.9.10"."lazy_static" or false) ||
         (f.wayland_sys."0.9.10".dlopen or false) ||
         (wayland_sys."0.9.10"."dlopen" or false); }
-      { "0.9.10".libc =
-        (f.wayland_sys."0.9.10".libc or false) ||
+      { "0.9.10"."libc" =
+        (f.wayland_sys."0.9.10"."libc" or false) ||
         (f.wayland_sys."0.9.10".server or false) ||
         (wayland_sys."0.9.10"."server" or false); }
+      { "0.9.10".default = (f.wayland_sys."0.9.10".default or true); }
     ];
   }) [
     (features_.dlib."${deps."wayland_sys"."0.9.10"."dlib"}" deps)
@@ -2609,6 +2689,7 @@ rec {
   crates.wayland_sys."0.12.5" = deps: { features?(features_.wayland_sys."0.12.5" deps {}) }: buildRustCrate {
     crateName = "wayland-sys";
     version = "0.12.5";
+    description = "FFI bindings to the various libwayland-*.so libraries. You should only need this crate if you are working on custom wayland protocol extensions. Look at the crate wayland-client for usable bindings.";
     authors = [ "Victor Berger <victor.berger@m4x.org>" ];
     sha256 = "0mwk5vc7mibxka5w66vy2qj32b72d1srqvp36nr15xfl9lwf3dc4";
     dependencies = mapFeatures features ([
@@ -2629,15 +2710,15 @@ rec {
     lazy_static."${deps.wayland_sys."0.12.5".lazy_static}".default = true;
     libc."${deps.wayland_sys."0.12.5".libc}".default = true;
     wayland_sys = fold recursiveUpdate {} [
-      { "0.12.5".default = (f.wayland_sys."0.12.5".default or true); }
-      { "0.12.5".lazy_static =
-        (f.wayland_sys."0.12.5".lazy_static or false) ||
+      { "0.12.5"."lazy_static" =
+        (f.wayland_sys."0.12.5"."lazy_static" or false) ||
         (f.wayland_sys."0.12.5".dlopen or false) ||
         (wayland_sys."0.12.5"."dlopen" or false); }
-      { "0.12.5".libc =
-        (f.wayland_sys."0.12.5".libc or false) ||
+      { "0.12.5"."libc" =
+        (f.wayland_sys."0.12.5"."libc" or false) ||
         (f.wayland_sys."0.12.5".server or false) ||
         (wayland_sys."0.12.5"."server" or false); }
+      { "0.12.5".default = (f.wayland_sys."0.12.5".default or true); }
     ];
   }) [
     (features_.dlib."${deps."wayland_sys"."0.12.5"."dlib"}" deps)
@@ -2652,6 +2733,7 @@ rec {
   crates.winapi."0.2.8" = deps: { features?(features_.winapi."0.2.8" deps {}) }: buildRustCrate {
     crateName = "winapi";
     version = "0.2.8";
+    description = "Types and constants for WinAPI bindings. See README for list of crates providing function bindings.";
     authors = [ "Peter Atashian <retep998@gmail.com>" ];
     sha256 = "0a45b58ywf12vb7gvj6h3j264nydynmzyqz8d8rqxsj6icqv82as";
   };
@@ -2666,6 +2748,7 @@ rec {
   crates.winapi."0.3.6" = deps: { features?(features_.winapi."0.3.6" deps {}) }: buildRustCrate {
     crateName = "winapi";
     version = "0.3.6";
+    description = "Raw FFI bindings for all of Windows API.";
     authors = [ "Peter Atashian <retep998@gmail.com>" ];
     sha256 = "1d9jfp4cjd82sr1q4dgdlrkvm33zhhav9d7ihr0nivqbncr059m4";
     build = "build.rs";
@@ -2693,6 +2776,7 @@ rec {
   crates.winapi_build."0.1.1" = deps: { features?(features_.winapi_build."0.1.1" deps {}) }: buildRustCrate {
     crateName = "winapi-build";
     version = "0.1.1";
+    description = "Common code for build.rs in WinAPI -sys crates.";
     authors = [ "Peter Atashian <retep998@gmail.com>" ];
     sha256 = "1lxlpi87rkhxcwp2ykf1ldw3p108hwm24nywf3jfrvmff4rjhqga";
     libName = "build";
@@ -2708,6 +2792,7 @@ rec {
   crates.winapi_i686_pc_windows_gnu."0.4.0" = deps: { features?(features_.winapi_i686_pc_windows_gnu."0.4.0" deps {}) }: buildRustCrate {
     crateName = "winapi-i686-pc-windows-gnu";
     version = "0.4.0";
+    description = "Import libraries for the i686-pc-windows-gnu target. Please don't use this crate directly, depend on winapi instead.";
     authors = [ "Peter Atashian <retep998@gmail.com>" ];
     sha256 = "05ihkij18r4gamjpxj4gra24514can762imjzlmak5wlzidplzrp";
     build = "build.rs";
@@ -2723,6 +2808,7 @@ rec {
   crates.winapi_x86_64_pc_windows_gnu."0.4.0" = deps: { features?(features_.winapi_x86_64_pc_windows_gnu."0.4.0" deps {}) }: buildRustCrate {
     crateName = "winapi-x86_64-pc-windows-gnu";
     version = "0.4.0";
+    description = "Import libraries for the x86_64-pc-windows-gnu target. Please don't use this crate directly, depend on winapi instead.";
     authors = [ "Peter Atashian <retep998@gmail.com>" ];
     sha256 = "0n1ylmlsb8yg1v583i4xy0qmqg42275flvbc51hdqjjfjcl9vlbj";
     build = "build.rs";
@@ -2738,6 +2824,7 @@ rec {
   crates.xcb."0.8.2" = deps: { features?(features_.xcb."0.8.2" deps {}) }: buildRustCrate {
     crateName = "xcb";
     version = "0.8.2";
+    description = "Rust bindings and wrappers for XCB";
     authors = [ "Remi Thebault <remi.thebault@gmail.com>" ];
     sha256 = "06l8jms57wvz01vx82a3cwak9b9qwdkadvpmkk1zimy2qg7i7dkl";
     build = "build.rs";
@@ -2755,41 +2842,40 @@ rec {
     libc."${deps.xcb."0.8.2".libc}".default = true;
     log."${deps.xcb."0.8.2".log}".default = true;
     xcb = fold recursiveUpdate {} [
-      { "0.8.2".composite =
-        (f.xcb."0.8.2".composite or false) ||
+      { "0.8.2"."composite" =
+        (f.xcb."0.8.2"."composite" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".damage =
-        (f.xcb."0.8.2".damage or false) ||
+      { "0.8.2"."damage" =
+        (f.xcb."0.8.2"."damage" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".default = (f.xcb."0.8.2".default or true); }
-      { "0.8.2".dpms =
-        (f.xcb."0.8.2".dpms or false) ||
+      { "0.8.2"."dpms" =
+        (f.xcb."0.8.2"."dpms" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".dri2 =
-        (f.xcb."0.8.2".dri2 or false) ||
+      { "0.8.2"."dri2" =
+        (f.xcb."0.8.2"."dri2" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".dri3 =
-        (f.xcb."0.8.2".dri3 or false) ||
+      { "0.8.2"."dri3" =
+        (f.xcb."0.8.2"."dri3" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".glx =
-        (f.xcb."0.8.2".glx or false) ||
+      { "0.8.2"."glx" =
+        (f.xcb."0.8.2"."glx" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".randr =
-        (f.xcb."0.8.2".randr or false) ||
+      { "0.8.2"."randr" =
+        (f.xcb."0.8.2"."randr" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".record =
-        (f.xcb."0.8.2".record or false) ||
+      { "0.8.2"."record" =
+        (f.xcb."0.8.2"."record" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".render =
-        (f.xcb."0.8.2".render or false) ||
+      { "0.8.2"."render" =
+        (f.xcb."0.8.2"."render" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false) ||
         (f.xcb."0.8.2".present or false) ||
@@ -2798,44 +2884,44 @@ rec {
         (xcb."0.8.2"."randr" or false) ||
         (f.xcb."0.8.2".xfixes or false) ||
         (xcb."0.8.2"."xfixes" or false); }
-      { "0.8.2".res =
-        (f.xcb."0.8.2".res or false) ||
+      { "0.8.2"."res" =
+        (f.xcb."0.8.2"."res" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".screensaver =
-        (f.xcb."0.8.2".screensaver or false) ||
+      { "0.8.2"."screensaver" =
+        (f.xcb."0.8.2"."screensaver" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".shape =
-        (f.xcb."0.8.2".shape or false) ||
+      { "0.8.2"."shape" =
+        (f.xcb."0.8.2"."shape" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false) ||
         (f.xcb."0.8.2".xfixes or false) ||
         (xcb."0.8.2"."xfixes" or false); }
-      { "0.8.2".shm =
-        (f.xcb."0.8.2".shm or false) ||
+      { "0.8.2"."shm" =
+        (f.xcb."0.8.2"."shm" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false) ||
         (f.xcb."0.8.2".xv or false) ||
         (xcb."0.8.2"."xv" or false); }
-      { "0.8.2".sync =
-        (f.xcb."0.8.2".sync or false) ||
+      { "0.8.2"."sync" =
+        (f.xcb."0.8.2"."sync" or false) ||
         (f.xcb."0.8.2".present or false) ||
         (xcb."0.8.2"."present" or false); }
-      { "0.8.2".thread =
-        (f.xcb."0.8.2".thread or false) ||
+      { "0.8.2"."thread" =
+        (f.xcb."0.8.2"."thread" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".xevie =
-        (f.xcb."0.8.2".xevie or false) ||
+      { "0.8.2"."xevie" =
+        (f.xcb."0.8.2"."xevie" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".xf86dri =
-        (f.xcb."0.8.2".xf86dri or false) ||
+      { "0.8.2"."xf86dri" =
+        (f.xcb."0.8.2"."xf86dri" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".xfixes =
-        (f.xcb."0.8.2".xfixes or false) ||
+      { "0.8.2"."xfixes" =
+        (f.xcb."0.8.2"."xfixes" or false) ||
         (f.xcb."0.8.2".composite or false) ||
         (xcb."0.8.2"."composite" or false) ||
         (f.xcb."0.8.2".damage or false) ||
@@ -2846,40 +2932,41 @@ rec {
         (xcb."0.8.2"."present" or false) ||
         (f.xcb."0.8.2".xinput or false) ||
         (xcb."0.8.2"."xinput" or false); }
-      { "0.8.2".xinerama =
-        (f.xcb."0.8.2".xinerama or false) ||
+      { "0.8.2"."xinerama" =
+        (f.xcb."0.8.2"."xinerama" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".xkb =
-        (f.xcb."0.8.2".xkb or false) ||
+      { "0.8.2"."xkb" =
+        (f.xcb."0.8.2"."xkb" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".xlib_xcb =
-        (f.xcb."0.8.2".xlib_xcb or false) ||
+      { "0.8.2"."xlib_xcb" =
+        (f.xcb."0.8.2"."xlib_xcb" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".xprint =
-        (f.xcb."0.8.2".xprint or false) ||
+      { "0.8.2"."xprint" =
+        (f.xcb."0.8.2"."xprint" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".xselinux =
-        (f.xcb."0.8.2".xselinux or false) ||
+      { "0.8.2"."xselinux" =
+        (f.xcb."0.8.2"."xselinux" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".xtest =
-        (f.xcb."0.8.2".xtest or false) ||
+      { "0.8.2"."xtest" =
+        (f.xcb."0.8.2"."xtest" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
-      { "0.8.2".xv =
-        (f.xcb."0.8.2".xv or false) ||
+      { "0.8.2"."xv" =
+        (f.xcb."0.8.2"."xv" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false) ||
         (f.xcb."0.8.2".xvmc or false) ||
         (xcb."0.8.2"."xvmc" or false); }
-      { "0.8.2".xvmc =
-        (f.xcb."0.8.2".xvmc or false) ||
+      { "0.8.2"."xvmc" =
+        (f.xcb."0.8.2"."xvmc" or false) ||
         (f.xcb."0.8.2".debug_all or false) ||
         (xcb."0.8.2"."debug_all" or false); }
+      { "0.8.2".default = (f.xcb."0.8.2".default or true); }
     ];
   }) [
     (features_.libc."${deps."xcb"."0.8.2"."libc"}" deps)
@@ -2894,6 +2981,7 @@ rec {
   crates.xml_rs."0.7.0" = deps: { features?(features_.xml_rs."0.7.0" deps {}) }: buildRustCrate {
     crateName = "xml-rs";
     version = "0.7.0";
+    description = "An XML library in pure Rust";
     authors = [ "Vladimir Matveev <vladimir.matweev@gmail.com>" ];
     sha256 = "12rynhqjgkg2hzy9x1d1232p9d9jm40bc3by5yzjv8gx089mflyb";
     libPath = "src/lib.rs";
