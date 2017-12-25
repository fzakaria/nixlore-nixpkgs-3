From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] way-cooler: 0.6.2 -> 0.7.0
Date: Mon, 25 Dec 2017 09:41:16 +0000
Message-ID: <33044.patch.4b15a3b52496@nixpkgs.nixlore.dev>
In-Reply-To: <33044@nixpkgs.nixlore.dev>
References: <33044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33044/commits/4b15a3b5249651c4a67b8b7c76f0be2a7fa3d91d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/way-cooler/default.nix    |  47 +-
 .../window-managers/way-cooler/way-cooler.nix | 924 +++++++++-------
 .../window-managers/way-cooler/wc-bg.nix      | 989 +++++++++---------
 .../window-managers/way-cooler/wc-grab.nix    |  14 +-
 .../window-managers/way-cooler/wc-lock.nix    | 529 +++++++++-
 5 files changed, 1584 insertions(+), 919 deletions(-)

diff --git a/pkgs/applications/window-managers/way-cooler/default.nix b/pkgs/applications/window-managers/way-cooler/default.nix
index 1830ee2c42a5..e00f3ee695a3 100644
--- a/pkgs/applications/window-managers/way-cooler/default.nix
+++ b/pkgs/applications/window-managers/way-cooler/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, fetchurl, pkgconfig, makeWrapper, symlinkJoin, writeShellScriptBin, callPackage, defaultCrateOverrides
-, wayland, wlc, dbus_libs, dbus_glib, cairo, libxkbcommon, pam, python3Packages, lemonbar
+, wayland, wlc, dbus_libs, dbus_glib, cairo, libxkbcommon, pam, python3Packages, lemonbar, gdk_pixbuf, lua5_3
 }:
 
 let
@@ -9,13 +9,17 @@ let
   fakegit = writeShellScriptBin "git" ''
     echo ""
   '';
-  way-cooler = ((callPackage ./way-cooler.nix {}).way_cooler_0_6_2.override {
+  way-cooler = ((callPackage ./way-cooler.nix {}).way_cooler_0_7_0.override {
     crateOverrides = defaultCrateOverrides // {
 
-    way-cooler = attrs: { buildInputs = [ wlc cairo libxkbcommon fakegit ]; };
+    way-cooler = attrs: { buildInputs = [ wlc cairo libxkbcommon fakegit gdk_pixbuf lua5_3 ]; };
     dbus = attrs: { buildInputs = [ pkgconfig dbus_libs ]; };
     gobject-sys = attrs: { buildInputs = [ dbus_glib ]; };
+    gio-sys = attrs: { buildInputs = [ dbus_glib ]; };
+    gdk-pixbuf-sys = attrs: { buildInputs = [ dbus_glib ]; };
+    gdk-pixbuf = attrs: { buildInputs = [ dbus_glib gdk_pixbuf ]; };
     cairo-rs = attrs: { buildInputs = [ cairo ]; };
+    xcb = attrs: { buildInputs = [ python3Packages.python ]; };
   };}).overrideAttrs (oldAttrs: rec {
     nativeBuildInputs = [ makeWrapper ];
 
@@ -23,34 +27,26 @@ let
       mkdir -p $out/etc
       cp -r config $out/etc/way-cooler
     '';
-    # prior v0.7 https://github.com/way-cooler/way-cooler/issues/395
     postFixup = ''
-      makeWrapper $out/bin/way_cooler $out/bin/way-cooler \
-        --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ wayland ]}"
+      cd $out/bin
+      mv way_cooler way-cooler
     '';
   });
-  wc-bg = ((callPackage ./wc-bg.nix {}).way_cooler_bg_0_2_1.override {
+  wc-bg = ((callPackage ./wc-bg.nix {}).wc_bg_0_3_0.override {
     crateOverrides = defaultCrateOverrides // {
 
     dbus = attrs: { buildInputs = [ pkgconfig dbus_libs ]; };
   };}).overrideAttrs (oldAttrs: rec {
+    nativeBuildInputs = [ makeWrapper ];
+
     postFixup = ''
-      cd $out/bin
-      mv way_cooler_bg way-cooler-bg
+      makeWrapper $out/bin/wc_bg $out/bin/wc-bg \
+        --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ wayland ]}"
     '';
   });
-  wc-grab = ((callPackage ./wc-grab.nix {}).wc_grab_0_2_0.override {
+  wc-grab = ((callPackage ./wc-grab.nix {}).wc_grab_0_3_0.override {
     crateOverrides = defaultCrateOverrides // {
 
-    wc-grab = attrs: {
-      src = fetchFromGitHub {
-        owner = "way-cooler";
-        repo = "way-cooler-grab";
-        rev = "v0.2.0";
-        sha256 = "1pc8rhvzdi6bi8g5w03i0ygbcpks9051c3d3yc290rgmmmmkmnwq";
-      };
-    };
-
     dbus = attrs: { buildInputs = [ pkgconfig dbus_libs ]; };
   };}).overrideAttrs (oldAttrs: rec {
     postFixup = ''
@@ -58,16 +54,17 @@ let
       mv wc_grab wc-grab
     '';
   });
-  wc-lock = ((callPackage ./wc-lock.nix {}).wc_lock_0_1_0.override {
-    crateOverrides = defaultCrateOverrides // { wc-lock = attrs: {
+  wc-lock = ((callPackage ./wc-lock.nix {}).wc_lock_0_2_1.override {
+    crateOverrides = defaultCrateOverrides // {
 
-    buildInputs = [ pam ];
-  };};}).overrideAttrs (oldAttrs: rec {
+    wc-lock = attrs: { buildInputs = [ pam ]; };
+    libdbus-sys = attrs: { buildInputs = [ pkgconfig dbus_libs ]; };
+  };}).overrideAttrs (oldAttrs: rec {
     nativeBuildInputs = [ makeWrapper ];
 
     postFixup = ''
       makeWrapper $out/bin/wc_lock $out/bin/wc-lock \
-        --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ libxkbcommon ]}"
+        --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ libxkbcommon wayland ]}"
     '';
   });
   # https://github.com/way-cooler/way-cooler/issues/446
@@ -102,7 +99,7 @@ let
     ${wc-bar-bare}/bin/bar.py $SELECTED $BACKGROUND $SELECTED_OTHER_WORKSPACE 2> /tmp/bar_debug.txt | ${lemonbar}/bin/lemonbar -B $BACKGROUND -F "#FFF" -n "lemonbar" -p -d
   '';
 in symlinkJoin rec {
-  version = "0.6.2";
+  version = "0.7.0";
   name = "way-cooler-with-extensions-${version}";
   paths = [ way-cooler wc-bg wc-grab wc-lock wc-bar ];
 
diff --git a/pkgs/applications/window-managers/way-cooler/way-cooler.nix b/pkgs/applications/window-managers/way-cooler/way-cooler.nix
index 816a1c887089..ec24ef992602 100644
--- a/pkgs/applications/window-managers/way-cooler/way-cooler.nix
+++ b/pkgs/applications/window-managers/way-cooler/way-cooler.nix
@@ -34,13 +34,6 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0an03kibhfcc0mcxf6a0mvbab0s7cggnvflw8jn0b15i351h828c";
       inherit dependencies buildDependencies features;
     };
-    bitflags_0_5_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "bitflags";
-      version = "0.5.0";
-      authors = [ "The Rust Project Developers" ];
-      sha256 = "0bgw1kiy121kikjrwj6zsd7l8n1gg1jirivzkc7zpjsvqa3p0hla";
-      inherit dependencies buildDependencies features;
-    };
     bitflags_0_6_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "bitflags";
       version = "0.6.0";
@@ -55,11 +48,18 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1hr72xg5slm0z4pxs2hiy4wcyx3jva70h58b7mid8l0a4c8f7gn5";
       inherit dependencies buildDependencies features;
     };
-    bitflags_0_8_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    bitflags_0_9_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "bitflags";
+      version = "0.9.1";
+      authors = [ "The Rust Project Developers" ];
+      sha256 = "18h073l5jd88rx4qdr95fjddr9rk79pb1aqnshzdnw16cfmb9rws";
+      inherit dependencies buildDependencies features;
+    };
+    bitflags_1_0_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "bitflags";
-      version = "0.8.2";
+      version = "1.0.1";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "0whaj3969ysqxzk620sk1isvq6vh85516f2fplvqjrw3syz44sb2";
+      sha256 = "0p4b3nr0s5nda2qmm7xdhnvh4lkqk3xd8l9ffmwbvqw137vx7mj1";
       inherit dependencies buildDependencies features;
     };
     c_vec_1_2_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -69,29 +69,29 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "15gm72wx9kd0n51454i58rmpkmig8swghrj2440frxxi9kqg97xd";
       inherit dependencies buildDependencies features;
     };
-    cairo_rs_0_1_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    cairo_rs_0_2_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "cairo-rs";
-      version = "0.1.3";
+      version = "0.2.0";
       authors = [ "The Gtk-rs Project Developers" ];
-      sha256 = "17wp5wh1jvn2ny8s6fckvbwn0x8ixha6xrqas1bqxd9ygm5g58w1";
+      sha256 = "0bcbhbyips15b7la4r43p4x57jv1w2ll8iwg9lxwvzz5k6c7iwvd";
       libName = "cairo";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    cairo_sys_rs_0_3_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    cairo_sys_rs_0_4_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "cairo-sys-rs";
-      version = "0.3.4";
+      version = "0.4.0";
       authors = [ "The Gtk-rs Project Developers" ];
-      sha256 = "1fzxshv7vysnnc2nywla6gj3hh00nr6cz1ak0mrxkg65rzrgxkww";
+      sha256 = "062nxihlydci65pyy2ldn7djkc9sm7a5xvkl8pxrsxfxvfapm5br";
       libName = "cairo_sys";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    cfg_if_0_1_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    cfg_if_0_1_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "cfg-if";
-      version = "0.1.0";
+      version = "0.1.2";
       authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
-      sha256 = "1grr9v6ijms84cvl1jqv5hp9clw9gn3l3g6kj9a31sdzvidd6v29";
+      sha256 = "0x06hvrrqy96m97593823vvxcgvjaxckghwyy2jcyc8qc7c6cyhi";
       inherit dependencies buildDependencies features;
     };
     dbus_0_4_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -116,18 +116,25 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "11mhh6g9vszp2ay3r46x4capnnmvvhx5hcp74bapxjhiixqjfvkr";
       inherit dependencies buildDependencies features;
     };
-    dtoa_0_4_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    dlib_0_4_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "dlib";
+      version = "0.4.0";
+      authors = [ "Victor Berger <victor.berger@m4x.org>" ];
+      sha256 = "08sy43rji5dyhyz8r4i0dz6zan1r1dz8sh6fk3c1jyhy8v8s96jr";
+      inherit dependencies buildDependencies features;
+    };
+    dtoa_0_4_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "dtoa";
-      version = "0.4.1";
+      version = "0.4.2";
       authors = [ "David Tolnay <dtolnay@gmail.com>" ];
-      sha256 = "0mgg4r90yby68qg7y8csbclhsm53ac26vsyq615viq535plllhzw";
+      sha256 = "1bxsh6fags7nr36vlz07ik2a1rzyipc8x1y30kjk832hf2pzadmw";
       inherit dependencies buildDependencies features;
     };
-    dummy_rustwlc_0_6_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    dummy_rustwlc_0_7_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "dummy-rustwlc";
-      version = "0.6.3";
+      version = "0.7.0";
       authors = [ "Snirk Immington <snirk.immington@gmail.com>" "Preston Carpenter <APragmaticPlace@gmail.com>" ];
-      sha256 = "09pcl2r3ifajgq794j4jqaq0n4kyb2z4aaavs1fr78w4fhrzqqmj";
+      sha256 = "1zfwwmw0p4acgmaq4i1g9ia5npjwfdrwhv1nx05wb4jqd83ia9nn";
       inherit dependencies buildDependencies features;
     };
     env_logger_0_3_5_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -137,64 +144,98 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1mvxiaaqsyjliv1mm1qaagjqiccw11mdyi3n9h9rf8y6wj15zycw";
       inherit dependencies buildDependencies features;
     };
-    fixedbitset_0_1_6_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    fixedbitset_0_1_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "fixedbitset";
-      version = "0.1.6";
+      version = "0.1.8";
       authors = [ "bluss" ];
-      sha256 = "1jcq0i41l888153v4jyb6q2kc9sjs004md5byfz5mprlmhdawha3";
+      sha256 = "18qr6w8jlfvhq825dr0mv9k0xqgb43sshdihbarc9khi9cz910a2";
       inherit dependencies buildDependencies features;
     };
-    gcc_0_3_46_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    fuchsia_zircon_0_2_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "fuchsia-zircon";
+      version = "0.2.1";
+      authors = [ "Raph Levien <raph@google.com>" ];
+      sha256 = "0yd4rd7ql1vdr349p6vgq2dnwmpylky1kjp8g1zgvp250jxrhddb";
+      inherit dependencies buildDependencies features;
+    };
+    fuchsia_zircon_sys_0_2_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "fuchsia-zircon-sys";
+      version = "0.2.0";
+      authors = [ "Raph Levien <raph@google.com>" ];
+      sha256 = "1yrqsrjwlhl3di6prxf5xmyd82gyjaysldbka5wwk83z11mpqh4w";
+      inherit dependencies buildDependencies features;
+    };
+    gcc_0_3_54_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "gcc";
-      version = "0.3.46";
+      version = "0.3.54";
       authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
-      sha256 = "17rbdxa2yapjymbdq7b930sc1ipiwhx4xz7hh48q4bz3d28zg6qb";
+      sha256 = "07a5i47r8achc6gxsba3ga17h9gnh4b9a2cak8vjg4hx62aajkr4";
+      inherit dependencies buildDependencies features;
+    };
+    gdk_pixbuf_0_2_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "gdk-pixbuf";
+      version = "0.2.0";
+      authors = [ "The Gtk-rs Project Developers" ];
+      sha256 = "082z1s30haa59ax35wsv06mj8z8bhhq0fac36g01qa77kpiphj5y";
+      libName = "gdk_pixbuf";
+      build = "build.rs";
+      inherit dependencies buildDependencies features;
+    };
+    gdk_pixbuf_sys_0_4_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "gdk-pixbuf-sys";
+      version = "0.4.0";
+      authors = [ "The Gtk-rs Project Developers" ];
+      sha256 = "1r98zdqqik3hh1l10jmhhcjx59yk4m0bs9pc7hnkwp2p6gm968vp";
+      libName = "gdk_pixbuf_sys";
+      build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    getopts_0_2_14_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    getopts_0_2_15_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "getopts";
-      version = "0.2.14";
+      version = "0.2.15";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "1wdz34vls97g9868h8kiw4wmwkbyxg4xm3xzvr1542hc3w4c7z0a";
+      sha256 = "14wm893ihscwwbwpd1xvjm23slaidridbl2p2ghwkx69xfzm9333";
+      inherit dependencies buildDependencies features;
+    };
+    gio_sys_0_4_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "gio-sys";
+      version = "0.4.0";
+      authors = [ "The Gtk-rs Project Developers" ];
+      sha256 = "064lv6h3qfgjzc6pbbxgln24b2fq9gxzh78z6d7fwfa97azllv2l";
+      libName = "gio_sys";
+      build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    glib_0_1_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    glib_0_3_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "glib";
-      version = "0.1.3";
+      version = "0.3.1";
       authors = [ "The Gtk-rs Project Developers" ];
-      sha256 = "1j2zwsnxlfdrj8wdi8yp3zl5l9nydsifgxspnwl6ijq3ywnjhcpa";
+      sha256 = "00s3n0pd8by1fk2l01mxmbnqq4ff6wadnkcf9jbjvr1l9bzgyqbl";
       inherit dependencies buildDependencies features;
     };
-    glib_sys_0_3_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    glib_sys_0_4_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "glib-sys";
-      version = "0.3.4";
+      version = "0.4.0";
       authors = [ "The Gtk-rs Project Developers" ];
-      sha256 = "06ymp4ljrjnb7cly0bixy3svxgnwpbx79499889dqakpfs7566rc";
+      sha256 = "153i1zmk824hdf8agkaqcgddlwpvgng71n7bdpaav5f4zzlfyp2w";
       libName = "glib_sys";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    gobject_sys_0_3_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    gobject_sys_0_4_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "gobject-sys";
-      version = "0.3.4";
+      version = "0.4.0";
       authors = [ "The Gtk-rs Project Developers" ];
-      sha256 = "0rrk3c94myhspyl3iq7k4kcm72zxl8bk3r7kvqv2f9lf6y820giw";
+      sha256 = "00zmcbzqfhn9w01cphhf3hbq8ldd9ajba7x07z59vv1gdq6wjzli";
       libName = "gobject_sys";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    hlua_0_1_9_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "hlua";
-      version = "0.1.9";
-      authors = [ "pierre.krieger1708@gmail.com" ];
-      sha256 = "1vn7w1rcaj9g04yx5jak09a3wpw7g3yx2fgn8ibx36z07vpf57fs";
-      inherit dependencies buildDependencies features;
-    };
-    itoa_0_3_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    itoa_0_3_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "itoa";
-      version = "0.3.1";
+      version = "0.3.4";
       authors = [ "David Tolnay <dtolnay@gmail.com>" ];
-      sha256 = "0jp1wvfw0qqbyz0whbycp7xr5nx1ds5plh4wsfyj503xmjf9ab4k";
+      sha256 = "1nfkzz6vrgj0d9l3yzjkkkqzdgs68y294fjdbl7jq118qi8xc9d9";
       inherit dependencies buildDependencies features;
     };
     json_macro_0_1_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -213,18 +254,18 @@ let kernel = buildPlatform.parsed.kernel.name;
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    lazy_static_0_2_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    lazy_static_0_2_9_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "lazy_static";
-      version = "0.2.8";
+      version = "0.2.9";
       authors = [ "Marvin Löbel <loebel.marvin@gmail.com>" ];
-      sha256 = "1xbpxx7cd5kl60g87g43q80jxyrsildhxfjc42jb1x4jncknpwbl";
+      sha256 = "08ldzr5292y3hvi6l6v8l4i6v95lm1aysmnfln65h10sqrfh6iw7";
       inherit dependencies buildDependencies features;
     };
-    libc_0_2_23_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    libc_0_2_33_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "libc";
-      version = "0.2.23";
+      version = "0.2.33";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "1i29f6k26fmv81c5bjc6hw2j95sd01h9ad66qxdc755b24xfa9jm";
+      sha256 = "1l7synziccnvarsq2kk22vps720ih6chmn016bhr2bq54hblbnl1";
       inherit dependencies buildDependencies features;
     };
     libloading_0_3_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -235,19 +276,19 @@ let kernel = buildPlatform.parsed.kernel.name;
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    log_0_3_7_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "log";
-      version = "0.3.7";
-      authors = [ "The Rust Project Developers" ];
-      sha256 = "1qxrwkhpfzhgcmfnw4bl9yy7wwr92wwbin3dp6izcfy58lr369v4";
+    libloading_0_4_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "libloading";
+      version = "0.4.2";
+      authors = [ "Simonas Kazlauskas <libloading@kazlauskas.me>" ];
+      sha256 = "12lg8g5girj34zvm1wihgqdncaldisdzx1md4fmhxk3r5xs77mbw";
+      build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    lua52_sys_0_0_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "lua52-sys";
-      version = "0.0.4";
-      authors = [ "Pierre Krieger <pierre.krieger1708@gmail.com>" ];
-      sha256 = "115i7k2dnnf4c1b2mxwf5mvqv2wsqmmxm3krphf5wjky20gi2ciz";
-      build = "build.rs";
+    log_0_3_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "log";
+      version = "0.3.8";
+      authors = [ "The Rust Project Developers" ];
+      sha256 = "1c43z4z85sxrsgir4s1hi84558ab5ic7jrn5qgmsiqcv90vvn006";
       inherit dependencies buildDependencies features;
     };
     memchr_0_1_11_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -265,32 +306,32 @@ let kernel = buildPlatform.parsed.kernel.name;
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    nix_0_8_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    nix_0_9_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "nix";
-      version = "0.8.1";
+      version = "0.9.0";
       authors = [ "The nix-rust Project Developers" ];
-      sha256 = "0iqmn55ajwcq91pl8xviwdvc2zrkaccajsp0nc9lbq9ydli0vhf9";
+      sha256 = "00p63bphzwwn460rja5l2wcpgmv7ljf7illf6n95cppx63d180q0";
       inherit dependencies buildDependencies features;
     };
-    num_traits_0_1_37_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    num_traits_0_1_40_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "num-traits";
-      version = "0.1.37";
+      version = "0.1.40";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "0rwzfmdjq6iz6plva2gi7agvy1w9sjs7aqjh0p115w57xiix2224";
+      sha256 = "1fr8ghp4i97q3agki54i0hpmqxv3s65i2mqd1pinc7w7arc3fplw";
       inherit dependencies buildDependencies features;
     };
-    ordermap_0_2_10_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    ordermap_0_3_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "ordermap";
-      version = "0.2.10";
+      version = "0.3.0";
       authors = [ "bluss" ];
-      sha256 = "1pj6d56nwi0wa7cnwl80dwz13vws9nf5s1b7k7i2dav35gkpwy1z";
+      sha256 = "034k1908qas8vh5i6fkkcyhcvrqifqymgrj5q25g49rjhcwaxlkr";
       inherit dependencies buildDependencies features;
     };
-    petgraph_0_4_5_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    petgraph_0_4_10_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "petgraph";
-      version = "0.4.5";
+      version = "0.4.10";
       authors = [ "bluss" "mitchmindtree" ];
-      sha256 = "0482id2flwnxkhj1443g384cvk7f9lva9n6wj2wsag9145zhpjzg";
+      sha256 = "1fdh2hwkrbf716qxdiasjn8jspvshhykclj8mwafdd8h241159sj";
       inherit dependencies buildDependencies features;
     };
     phf_0_7_21_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -330,11 +371,11 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "06k8fxgrsrxj8mjpjcq1n7mn2p1shpxif4zg9y5h09c7vy20s146";
       inherit dependencies buildDependencies features;
     };
-    rand_0_3_15_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    rand_0_3_18_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "rand";
-      version = "0.3.15";
+      version = "0.3.18";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "1fs30rc1xic40s1n7l3y7pxzfifpy03mgrvhy5ggp5p7zjfv3rr8";
+      sha256 = "15d7c3myn968dzjs0a2pgv58hzdavxnq6swgj032lw2v966ir4xv";
       inherit dependencies buildDependencies features;
     };
     regex_0_1_80_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -351,6 +392,13 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1mzhphkbwppwd1zam2jkgjk550cqgf6506i87bw2yzrvcsraiw7m";
       inherit dependencies buildDependencies features;
     };
+    rlua_0_9_7_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "rlua";
+      version = "0.9.7";
+      authors = [ "kyren <catherine@chucklefish.org>" ];
+      sha256 = "1671b5ga54aq49sqx69hvnjr732hf9jpqwswwxgpcqq8q05mfzgp";
+      inherit dependencies buildDependencies features;
+    };
     rustc_serialize_0_3_24_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "rustc-serialize";
       version = "0.3.24";
@@ -365,11 +413,11 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0plm9pbyvcwfibd0kbhzil9xmr1bvqi8fgwlfw0x4vali8s6s99p";
       inherit dependencies buildDependencies features;
     };
-    rustwlc_0_6_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    rustwlc_0_7_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "rustwlc";
-      version = "0.6.2";
+      version = "0.7.0";
       authors = [ "Snirk Immington <snirk.immington@gmail.com>" "Timidger <apragmaticplace@gmail.com>" ];
-      sha256 = "16k8wzyvn1syxcjimy2vh7hc6jlbw31v03ysrzrqgfwncmwx5b2d";
+      sha256 = "0gqi9pdw74al33ja25h33q68vnfklj3gpjgkiqqbr3gflgli5h1i";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
@@ -423,6 +471,13 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "19p0zrs24rdwjvpi10jig5ms3sxj00pv8shkr9cpddri8cdghqp7";
       inherit dependencies buildDependencies features;
     };
+    token_store_0_1_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "token_store";
+      version = "0.1.2";
+      authors = [ "Victor Berger <victor.berger@m4x.org>" ];
+      sha256 = "1v7acraqyh6iibg87pwkxm41v783sminxm5k9f4ndra7r0vq4zvq";
+      inherit dependencies buildDependencies features;
+    };
     utf8_ranges_0_1_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "utf8-ranges";
       version = "0.1.3";
@@ -444,26 +499,26 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0h1dm0dx8dhf56a83k68mijyxigqhizpskwxfdrs1drwv2cdclv3";
       inherit dependencies buildDependencies features;
     };
-    way_cooler_0_6_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    way_cooler_0_7_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "way-cooler";
-      version = "0.6.2";
+      version = "0.7.0";
       authors = [ "Snirk Immington <snirk.immington@gmail.com>" "Timidger <apragmaticplace@gmail.com>" ];
-      sha256 = "0ygzgjjhf54fcpk6sbi0acbyki4ff1v7wyckfk4lhv4ycpg9v3cj";
+      sha256 = "17zxnn4kbbvcl7jvr9c46gl4l2zyxaax1qhr17pm0q08gaj7s05q";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    wayland_scanner_0_9_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    wayland_scanner_0_12_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "wayland-scanner";
-      version = "0.9.4";
+      version = "0.12.2";
       authors = [ "Victor Berger <victor.berger@m4x.org>" ];
-      sha256 = "1kdhpm1gkn99sj8vxhyr1x6nxnhm0cjvypajycvn2fa9sdpgw8yc";
+      sha256 = "0xmm1paxb1slhh6zpq330jpd92gg8bk2jkhwlicq28wfnxyahcrh";
       inherit dependencies buildDependencies features;
     };
-    wayland_server_0_9_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    wayland_server_0_12_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "wayland-server";
-      version = "0.9.4";
+      version = "0.12.2";
       authors = [ "Victor Berger <victor.berger@m4x.org>" ];
-      sha256 = "1aqidrac0z7ny65yhfv9inl3xmdmph21yhmyd3k0nafyghgg9pxw";
+      sha256 = "0svyl1kb6m6ny6787k6bf1i9ls44vxrm44a6py05ycjlaw8rzqwv";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
@@ -474,11 +529,18 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0m6db0kld2d4xv4ai9kxlqrh362hwi0030b4zbss0sfha1hx5mfl";
       inherit dependencies buildDependencies features;
     };
-    wayland_sys_0_9_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    wayland_sys_0_9_10_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "wayland-sys";
+      version = "0.9.10";
+      authors = [ "Victor Berger <victor.berger@m4x.org>" ];
+      sha256 = "011q7lfii222whvif39asvryl1sf3rc1fxp8qs8gh84kr4mna0k8";
+      inherit dependencies buildDependencies features;
+    };
+    wayland_sys_0_12_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "wayland-sys";
-      version = "0.9.4";
+      version = "0.12.2";
       authors = [ "Victor Berger <victor.berger@m4x.org>" ];
-      sha256 = "0vqrc46ib5hgbq6djghapairbjskdncas09k680f7pwylbi7yzcj";
+      sha256 = "1x8k0vjcplg3iarprpldygp27058gzcaf6k0jn8rckyfghq4q1b6";
       inherit dependencies buildDependencies features;
     };
     winapi_0_2_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -496,11 +558,19 @@ let kernel = buildPlatform.parsed.kernel.name;
       libName = "build";
       inherit dependencies buildDependencies features;
     };
-    xml_rs_0_3_6_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    xcb_0_8_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "xcb";
+      version = "0.8.1";
+      authors = [ "Remi Thebault <remi.thebault@gmail.com>" ];
+      sha256 = "12jk8rbbmw3h9w0c7idvjph5bx0qpjgrv0nql2cfwy571j9qxb7j";
+      build = "build.rs";
+      inherit dependencies buildDependencies features;
+    };
+    xml_rs_0_7_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "xml-rs";
-      version = "0.3.6";
+      version = "0.7.0";
       authors = [ "Vladimir Matveev <vladimir.matweev@gmail.com>" ];
-      sha256 = "1g1cclib7fj900m4669vxlz45lxcq0m36g7cd8chl494c2xsgj15";
+      sha256 = "12rynhqjgkg2hzy9x1d1232p9d9jm40bc3by5yzjv8gx089mflyb";
       libPath = "src/lib.rs";
       libName = "xml";
       crateBin = [ {  name = "xml-analyze";  path = "src/analyze.rs"; } ];
@@ -517,54 +587,57 @@ rec {
     features = mkFeatures bitflags_0_4_0_features;
   };
   bitflags_0_4_0_features."".self = true;
-  bitflags_0_5_0 = bitflags_0_5_0_ rec {
-    features = mkFeatures bitflags_0_5_0_features;
-  };
-  bitflags_0_5_0_features."".self = true;
   bitflags_0_6_0 = bitflags_0_6_0_ rec {};
   bitflags_0_7_0 = bitflags_0_7_0_ rec {};
-  bitflags_0_8_2 = bitflags_0_8_2_ rec {
-    features = mkFeatures bitflags_0_8_2_features;
+  bitflags_0_9_1 = bitflags_0_9_1_ rec {
+    features = mkFeatures bitflags_0_9_1_features;
+  };
+  bitflags_0_9_1_features."example_generated".self_default = hasDefault bitflags_0_9_1_features;
+  bitflags_1_0_1 = bitflags_1_0_1_ rec {
+    features = mkFeatures bitflags_1_0_1_features;
   };
-  bitflags_0_8_2_features."i128".self_unstable = hasFeature (bitflags_0_8_2_features."unstable" or {});
+  bitflags_1_0_1_features."example_generated".self_default = hasDefault bitflags_1_0_1_features;
   c_vec_1_2_1 = c_vec_1_2_1_ rec {};
-  cairo_rs_0_1_3 = cairo_rs_0_1_3_ rec {
-    dependencies = [ c_vec_1_2_1 cairo_sys_rs_0_3_4 glib_0_1_3 libc_0_2_23 ]
-      ++ (if lib.lists.any (x: x == "glib") features then [glib_0_1_3] else [])
+  cairo_rs_0_2_0 = cairo_rs_0_2_0_ rec {
+    dependencies = [ c_vec_1_2_1 cairo_sys_rs_0_4_0 glib_0_3_1 glib_sys_0_4_0 libc_0_2_33 ]
+      ++ (if lib.lists.any (x: x == "glib") features then [glib_0_3_1] else [])      ++ (if lib.lists.any (x: x == "glib-sys") features then [glib_sys_0_4_0] else [])
       ++ (if kernel == "windows" then [ winapi_0_2_8 ] else []);
     buildDependencies = [];
-    features = mkFeatures cairo_rs_0_1_3_features;
-  };
-  cairo_rs_0_1_3_features."".self = true;
-  cairo_rs_0_1_3_features."glib".self_default = hasDefault cairo_rs_0_1_3_features;
-  cairo_rs_0_1_3_features."gtk-rs-lgpl-docs".self_embed-lgpl-docs = hasFeature (cairo_rs_0_1_3_features."embed-lgpl-docs" or {});
-  cairo_rs_0_1_3_features."gtk-rs-lgpl-docs".self_purge-lgpl-docs = hasFeature (cairo_rs_0_1_3_features."purge-lgpl-docs" or {});
-  c_vec_1_2_1_features."default".from_cairo_rs_0_1_3__default = true;
-  cairo_sys_rs_0_3_4_features."png".from_cairo_rs_0_1_3__png = hasFeature (cairo_rs_0_1_3_features."png" or {});
-  cairo_sys_rs_0_3_4_features."v1_12".from_cairo_rs_0_1_3__v1_12 = hasFeature (cairo_rs_0_1_3_features."v1_12" or {});
-  cairo_sys_rs_0_3_4_features."xcb".from_cairo_rs_0_1_3__xcb = hasFeature (cairo_rs_0_1_3_features."xcb" or {});
-  cairo_sys_rs_0_3_4_features."default".from_cairo_rs_0_1_3__default = true;
-  glib_0_1_3_features."default".from_cairo_rs_0_1_3__default = true;
-  libc_0_2_23_features."default".from_cairo_rs_0_1_3__default = true;
-  winapi_0_2_8_features."default".from_cairo_rs_0_1_3__default = true;
-  cairo_sys_rs_0_3_4 = cairo_sys_rs_0_3_4_ rec {
-    dependencies = [ libc_0_2_23 ]
+    features = mkFeatures cairo_rs_0_2_0_features;
+  };
+  cairo_rs_0_2_0_features."".self = true;
+  cairo_rs_0_2_0_features."use_glib".self_default = hasDefault cairo_rs_0_2_0_features;
+  cairo_rs_0_2_0_features."gtk-rs-lgpl-docs".self_embed-lgpl-docs = hasFeature (cairo_rs_0_2_0_features."embed-lgpl-docs" or {});
+  cairo_rs_0_2_0_features."gtk-rs-lgpl-docs".self_purge-lgpl-docs = hasFeature (cairo_rs_0_2_0_features."purge-lgpl-docs" or {});
+  cairo_rs_0_2_0_features."glib".self_use_glib = hasFeature (cairo_rs_0_2_0_features."use_glib" or {});
+  cairo_rs_0_2_0_features."glib-sys".self_use_glib = hasFeature (cairo_rs_0_2_0_features."use_glib" or {});
+  c_vec_1_2_1_features."default".from_cairo_rs_0_2_0__default = true;
+  cairo_sys_rs_0_4_0_features."png".from_cairo_rs_0_2_0__png = hasFeature (cairo_rs_0_2_0_features."png" or {});
+  cairo_sys_rs_0_4_0_features."v1_12".from_cairo_rs_0_2_0__v1_12 = hasFeature (cairo_rs_0_2_0_features."v1_12" or {});
+  cairo_sys_rs_0_4_0_features."xcb".from_cairo_rs_0_2_0__xcb = hasFeature (cairo_rs_0_2_0_features."xcb" or {});
+  cairo_sys_rs_0_4_0_features."default".from_cairo_rs_0_2_0__default = true;
+  glib_0_3_1_features."default".from_cairo_rs_0_2_0__default = true;
+  glib_sys_0_4_0_features."default".from_cairo_rs_0_2_0__default = true;
+  libc_0_2_33_features."default".from_cairo_rs_0_2_0__default = true;
+  winapi_0_2_8_features."default".from_cairo_rs_0_2_0__default = true;
+  cairo_sys_rs_0_4_0 = cairo_sys_rs_0_4_0_ rec {
+    dependencies = [ libc_0_2_33 ]
       ++ (if kernel == "windows" then [ winapi_0_2_8 ] else []);
     buildDependencies = [ pkg_config_0_3_9 ];
-    features = mkFeatures cairo_sys_rs_0_3_4_features;
-  };
-  cairo_sys_rs_0_3_4_features."v1_12".self_v1_14 = hasFeature (cairo_sys_rs_0_3_4_features."v1_14" or {});
-  cairo_sys_rs_0_3_4_features."x11".self_xlib = hasFeature (cairo_sys_rs_0_3_4_features."xlib" or {});
-  libc_0_2_23_features."default".from_cairo_sys_rs_0_3_4__default = true;
-  x11_0_0_0_features."xlib".from_cairo_sys_rs_0_3_4 = true;
-  x11_0_0_0_features."default".from_cairo_sys_rs_0_3_4__default = true;
-  winapi_0_2_8_features."default".from_cairo_sys_rs_0_3_4__default = true;
-  cfg_if_0_1_0 = cfg_if_0_1_0_ rec {};
+    features = mkFeatures cairo_sys_rs_0_4_0_features;
+  };
+  cairo_sys_rs_0_4_0_features."v1_12".self_v1_14 = hasFeature (cairo_sys_rs_0_4_0_features."v1_14" or {});
+  cairo_sys_rs_0_4_0_features."x11".self_xlib = hasFeature (cairo_sys_rs_0_4_0_features."xlib" or {});
+  libc_0_2_33_features."default".from_cairo_sys_rs_0_4_0__default = true;
+  x11_0_0_0_features."xlib".from_cairo_sys_rs_0_4_0 = true;
+  x11_0_0_0_features."default".from_cairo_sys_rs_0_4_0__default = true;
+  winapi_0_2_8_features."default".from_cairo_sys_rs_0_4_0__default = true;
+  cfg_if_0_1_2 = cfg_if_0_1_2_ rec {};
   dbus_0_4_1 = dbus_0_4_1_ rec {
-    dependencies = [ libc_0_2_23 ];
+    dependencies = [ libc_0_2_33 ];
     buildDependencies = [ pkg_config_0_3_9 ];
   };
-  libc_0_2_23_features."default".from_dbus_0_4_1__default = true;
+  libc_0_2_33_features."default".from_dbus_0_4_1__default = true;
   dbus_macros_0_0_6 = dbus_macros_0_0_6_ rec {
     dependencies = [ dbus_0_4_1 ];
   };
@@ -575,88 +648,152 @@ rec {
   };
   dlib_0_3_1_features."".self = true;
   libloading_0_3_4_features."default".from_dlib_0_3_1__default = true;
-  dtoa_0_4_1 = dtoa_0_4_1_ rec {};
-  dummy_rustwlc_0_6_3 = dummy_rustwlc_0_6_3_ rec {
-    dependencies = [ bitflags_0_6_0 libc_0_2_23 wayland_sys_0_9_4 ];
-  };
-  bitflags_0_6_0_features."default".from_dummy_rustwlc_0_6_3__default = true;
-  libc_0_2_23_features."default".from_dummy_rustwlc_0_6_3__default = true;
-  wayland_sys_0_9_4_features."server".from_dummy_rustwlc_0_6_3 = true;
-  wayland_sys_0_9_4_features."dlopen".from_dummy_rustwlc_0_6_3 = true;
-  wayland_sys_0_9_4_features."default".from_dummy_rustwlc_0_6_3__default = true;
+  dlib_0_4_0 = dlib_0_4_0_ rec {
+    dependencies = [ libloading_0_4_2 ];
+    features = mkFeatures dlib_0_4_0_features;
+  };
+  dlib_0_4_0_features."".self = true;
+  libloading_0_4_2_features."default".from_dlib_0_4_0__default = true;
+  dtoa_0_4_2 = dtoa_0_4_2_ rec {};
+  dummy_rustwlc_0_7_0 = dummy_rustwlc_0_7_0_ rec {
+    dependencies = [ bitflags_0_6_0 libc_0_2_33 wayland_sys_0_9_10 ];
+  };
+  bitflags_0_6_0_features."default".from_dummy_rustwlc_0_7_0__default = true;
+  libc_0_2_33_features."default".from_dummy_rustwlc_0_7_0__default = true;
+  wayland_sys_0_9_10_features."server".from_dummy_rustwlc_0_7_0 = true;
+  wayland_sys_0_9_10_features."dlopen".from_dummy_rustwlc_0_7_0 = true;
+  wayland_sys_0_9_10_features."default".from_dummy_rustwlc_0_7_0__default = true;
   env_logger_0_3_5 = env_logger_0_3_5_ rec {
-    dependencies = [ log_0_3_7 regex_0_1_80 ]
+    dependencies = [ log_0_3_8 regex_0_1_80 ]
       ++ (if lib.lists.any (x: x == "regex") features then [regex_0_1_80] else []);
     features = mkFeatures env_logger_0_3_5_features;
   };
   env_logger_0_3_5_features."".self = true;
   env_logger_0_3_5_features."regex".self_default = hasDefault env_logger_0_3_5_features;
-  log_0_3_7_features."default".from_env_logger_0_3_5__default = true;
+  log_0_3_8_features."default".from_env_logger_0_3_5__default = true;
   regex_0_1_80_features."default".from_env_logger_0_3_5__default = true;
-  fixedbitset_0_1_6 = fixedbitset_0_1_6_ rec {};
-  gcc_0_3_46 = gcc_0_3_46_ rec {
+  fixedbitset_0_1_8 = fixedbitset_0_1_8_ rec {};
+  fuchsia_zircon_0_2_1 = fuchsia_zircon_0_2_1_ rec {
+    dependencies = [ fuchsia_zircon_sys_0_2_0 ];
+  };
+  fuchsia_zircon_sys_0_2_0_features."default".from_fuchsia_zircon_0_2_1__default = true;
+  fuchsia_zircon_sys_0_2_0 = fuchsia_zircon_sys_0_2_0_ rec {
+    dependencies = [ bitflags_0_7_0 ];
+  };
+  bitflags_0_7_0_features."default".from_fuchsia_zircon_sys_0_2_0__default = true;
+  gcc_0_3_54 = gcc_0_3_54_ rec {
     dependencies = [];
-    features = mkFeatures gcc_0_3_46_features;
-  };
-  gcc_0_3_46_features."rayon".self_parallel = hasFeature (gcc_0_3_46_features."parallel" or {});
-  rayon_0_0_0_features."default".from_gcc_0_3_46__default = true;
-  getopts_0_2_14 = getopts_0_2_14_ rec {};
-  glib_0_1_3 = glib_0_1_3_ rec {
-    dependencies = [ bitflags_0_5_0 glib_sys_0_3_4 gobject_sys_0_3_4 lazy_static_0_2_8 libc_0_2_23 ];
-    features = mkFeatures glib_0_1_3_features;
-  };
-  glib_0_1_3_features."v2_38".self_v2_40 = hasFeature (glib_0_1_3_features."v2_40" or {});
-  glib_0_1_3_features."v2_40".self_v2_44 = hasFeature (glib_0_1_3_features."v2_44" or {});
-  glib_0_1_3_features."v2_44".self_v2_46 = hasFeature (glib_0_1_3_features."v2_46" or {});
-  glib_0_1_3_features."v2_46".self_v2_48 = hasFeature (glib_0_1_3_features."v2_48" or {});
-  glib_0_1_3_features."v2_48".self_v2_50 = hasFeature (glib_0_1_3_features."v2_50" or {});
-  bitflags_0_5_0_features."default".from_glib_0_1_3__default = true;
-  glib_sys_0_3_4_features."v2_38".from_glib_0_1_3__v2_38 = hasFeature (glib_0_1_3_features."v2_38" or {});
-  glib_sys_0_3_4_features."v2_40".from_glib_0_1_3__v2_40 = hasFeature (glib_0_1_3_features."v2_40" or {});
-  glib_sys_0_3_4_features."v2_44".from_glib_0_1_3__v2_44 = hasFeature (glib_0_1_3_features."v2_44" or {});
-  glib_sys_0_3_4_features."v2_46".from_glib_0_1_3__v2_46 = hasFeature (glib_0_1_3_features."v2_46" or {});
-  glib_sys_0_3_4_features."v2_48".from_glib_0_1_3__v2_48 = hasFeature (glib_0_1_3_features."v2_48" or {});
-  glib_sys_0_3_4_features."v2_50".from_glib_0_1_3__v2_50 = hasFeature (glib_0_1_3_features."v2_50" or {});
-  glib_sys_0_3_4_features."default".from_glib_0_1_3__default = true;
-  gobject_sys_0_3_4_features."v2_38".from_glib_0_1_3__v2_38 = hasFeature (glib_0_1_3_features."v2_38" or {});
-  gobject_sys_0_3_4_features."v2_44".from_glib_0_1_3__v2_44 = hasFeature (glib_0_1_3_features."v2_44" or {});
-  gobject_sys_0_3_4_features."v2_46".from_glib_0_1_3__v2_46 = hasFeature (glib_0_1_3_features."v2_46" or {});
-  gobject_sys_0_3_4_features."default".from_glib_0_1_3__default = true;
-  lazy_static_0_2_8_features."default".from_glib_0_1_3__default = true;
-  libc_0_2_23_features."default".from_glib_0_1_3__default = true;
-  glib_sys_0_3_4 = glib_sys_0_3_4_ rec {
-    dependencies = [ bitflags_0_8_2 libc_0_2_23 ];
+    features = mkFeatures gcc_0_3_54_features;
+  };
+  gcc_0_3_54_features."rayon".self_parallel = hasFeature (gcc_0_3_54_features."parallel" or {});
+  rayon_0_0_0_features."default".from_gcc_0_3_54__default = true;
+  gdk_pixbuf_0_2_0 = gdk_pixbuf_0_2_0_ rec {
+    dependencies = [ gdk_pixbuf_sys_0_4_0 glib_0_3_1 glib_sys_0_4_0 gobject_sys_0_4_0 libc_0_2_33 ];
+    buildDependencies = [];
+    features = mkFeatures gdk_pixbuf_0_2_0_features;
+  };
+  gdk_pixbuf_0_2_0_features."gtk-rs-lgpl-docs".self_embed-lgpl-docs = hasFeature (gdk_pixbuf_0_2_0_features."embed-lgpl-docs" or {});
+  gdk_pixbuf_0_2_0_features."gtk-rs-lgpl-docs".self_purge-lgpl-docs = hasFeature (gdk_pixbuf_0_2_0_features."purge-lgpl-docs" or {});
+  gdk_pixbuf_0_2_0_features."v2_28".self_v2_30 = hasFeature (gdk_pixbuf_0_2_0_features."v2_30" or {});
+  gdk_pixbuf_0_2_0_features."v2_30".self_v2_32 = hasFeature (gdk_pixbuf_0_2_0_features."v2_32" or {});
+  gdk_pixbuf_0_2_0_features."v2_32".self_v2_36 = hasFeature (gdk_pixbuf_0_2_0_features."v2_36" or {});
+  gdk_pixbuf_sys_0_4_0_features."v2_28".from_gdk_pixbuf_0_2_0__v2_28 = hasFeature (gdk_pixbuf_0_2_0_features."v2_28" or {});
+  gdk_pixbuf_sys_0_4_0_features."v2_30".from_gdk_pixbuf_0_2_0__v2_30 = hasFeature (gdk_pixbuf_0_2_0_features."v2_30" or {});
+  gdk_pixbuf_sys_0_4_0_features."v2_32".from_gdk_pixbuf_0_2_0__v2_32 = hasFeature (gdk_pixbuf_0_2_0_features."v2_32" or {});
+  gdk_pixbuf_sys_0_4_0_features."v2_36".from_gdk_pixbuf_0_2_0__v2_36 = hasFeature (gdk_pixbuf_0_2_0_features."v2_36" or {});
+  gdk_pixbuf_sys_0_4_0_features."default".from_gdk_pixbuf_0_2_0__default = true;
+  glib_0_3_1_features."default".from_gdk_pixbuf_0_2_0__default = true;
+  glib_sys_0_4_0_features."default".from_gdk_pixbuf_0_2_0__default = true;
+  gobject_sys_0_4_0_features."default".from_gdk_pixbuf_0_2_0__default = true;
+  libc_0_2_33_features."default".from_gdk_pixbuf_0_2_0__default = true;
+  gdk_pixbuf_sys_0_4_0 = gdk_pixbuf_sys_0_4_0_ rec {
+    dependencies = [ bitflags_0_9_1 gio_sys_0_4_0 glib_sys_0_4_0 gobject_sys_0_4_0 libc_0_2_33 ];
     buildDependencies = [ pkg_config_0_3_9 ];
-    features = mkFeatures glib_sys_0_3_4_features;
-  };
-  glib_sys_0_3_4_features."v2_34".self_v2_36 = hasFeature (glib_sys_0_3_4_features."v2_36" or {});
-  glib_sys_0_3_4_features."v2_36".self_v2_38 = hasFeature (glib_sys_0_3_4_features."v2_38" or {});
-  glib_sys_0_3_4_features."v2_38".self_v2_40 = hasFeature (glib_sys_0_3_4_features."v2_40" or {});
-  glib_sys_0_3_4_features."v2_40".self_v2_44 = hasFeature (glib_sys_0_3_4_features."v2_44" or {});
-  glib_sys_0_3_4_features."v2_44".self_v2_46 = hasFeature (glib_sys_0_3_4_features."v2_46" or {});
-  glib_sys_0_3_4_features."v2_46".self_v2_48 = hasFeature (glib_sys_0_3_4_features."v2_48" or {});
-  glib_sys_0_3_4_features."v2_48".self_v2_50 = hasFeature (glib_sys_0_3_4_features."v2_50" or {});
-  bitflags_0_8_2_features."default".from_glib_sys_0_3_4__default = true;
-  libc_0_2_23_features."default".from_glib_sys_0_3_4__default = true;
-  gobject_sys_0_3_4 = gobject_sys_0_3_4_ rec {
-    dependencies = [ bitflags_0_8_2 glib_sys_0_3_4 libc_0_2_23 ];
+    features = mkFeatures gdk_pixbuf_sys_0_4_0_features;
+  };
+  gdk_pixbuf_sys_0_4_0_features."v2_28".self_v2_30 = hasFeature (gdk_pixbuf_sys_0_4_0_features."v2_30" or {});
+  gdk_pixbuf_sys_0_4_0_features."v2_30".self_v2_32 = hasFeature (gdk_pixbuf_sys_0_4_0_features."v2_32" or {});
+  gdk_pixbuf_sys_0_4_0_features."v2_32".self_v2_36 = hasFeature (gdk_pixbuf_sys_0_4_0_features."v2_36" or {});
+  bitflags_0_9_1_features."default".from_gdk_pixbuf_sys_0_4_0__default = true;
+  gio_sys_0_4_0_features."default".from_gdk_pixbuf_sys_0_4_0__default = true;
+  glib_sys_0_4_0_features."default".from_gdk_pixbuf_sys_0_4_0__default = true;
+  gobject_sys_0_4_0_features."default".from_gdk_pixbuf_sys_0_4_0__default = true;
+  libc_0_2_33_features."default".from_gdk_pixbuf_sys_0_4_0__default = true;
+  getopts_0_2_15 = getopts_0_2_15_ rec {};
+  gio_sys_0_4_0 = gio_sys_0_4_0_ rec {
+    dependencies = [ bitflags_0_9_1 glib_sys_0_4_0 gobject_sys_0_4_0 libc_0_2_33 ];
     buildDependencies = [ pkg_config_0_3_9 ];
-    features = mkFeatures gobject_sys_0_3_4_features;
-  };
-  gobject_sys_0_3_4_features."v2_34".self_v2_36 = hasFeature (gobject_sys_0_3_4_features."v2_36" or {});
-  gobject_sys_0_3_4_features."v2_36".self_v2_38 = hasFeature (gobject_sys_0_3_4_features."v2_38" or {});
-  gobject_sys_0_3_4_features."v2_38".self_v2_42 = hasFeature (gobject_sys_0_3_4_features."v2_42" or {});
-  gobject_sys_0_3_4_features."v2_42".self_v2_44 = hasFeature (gobject_sys_0_3_4_features."v2_44" or {});
-  gobject_sys_0_3_4_features."v2_44".self_v2_46 = hasFeature (gobject_sys_0_3_4_features."v2_46" or {});
-  bitflags_0_8_2_features."default".from_gobject_sys_0_3_4__default = true;
-  glib_sys_0_3_4_features."default".from_gobject_sys_0_3_4__default = true;
-  libc_0_2_23_features."default".from_gobject_sys_0_3_4__default = true;
-  hlua_0_1_9 = hlua_0_1_9_ rec {
-    dependencies = [ libc_0_2_23 lua52_sys_0_0_4 ];
-  };
-  libc_0_2_23_features."default".from_hlua_0_1_9__default = true;
-  lua52_sys_0_0_4_features."default".from_hlua_0_1_9__default = true;
-  itoa_0_3_1 = itoa_0_3_1_ rec {};
+    features = mkFeatures gio_sys_0_4_0_features;
+  };
+  gio_sys_0_4_0_features."v2_34".self_v2_36 = hasFeature (gio_sys_0_4_0_features."v2_36" or {});
+  gio_sys_0_4_0_features."v2_36".self_v2_38 = hasFeature (gio_sys_0_4_0_features."v2_38" or {});
+  gio_sys_0_4_0_features."v2_38".self_v2_40 = hasFeature (gio_sys_0_4_0_features."v2_40" or {});
+  gio_sys_0_4_0_features."v2_40".self_v2_42 = hasFeature (gio_sys_0_4_0_features."v2_42" or {});
+  gio_sys_0_4_0_features."v2_42".self_v2_44 = hasFeature (gio_sys_0_4_0_features."v2_44" or {});
+  gio_sys_0_4_0_features."v2_44".self_v2_46 = hasFeature (gio_sys_0_4_0_features."v2_46" or {});
+  gio_sys_0_4_0_features."v2_46".self_v2_48 = hasFeature (gio_sys_0_4_0_features."v2_48" or {});
+  gio_sys_0_4_0_features."v2_48".self_v2_50 = hasFeature (gio_sys_0_4_0_features."v2_50" or {});
+  bitflags_0_9_1_features."default".from_gio_sys_0_4_0__default = true;
+  glib_sys_0_4_0_features."default".from_gio_sys_0_4_0__default = true;
+  gobject_sys_0_4_0_features."default".from_gio_sys_0_4_0__default = true;
+  libc_0_2_33_features."default".from_gio_sys_0_4_0__default = true;
+  glib_0_3_1 = glib_0_3_1_ rec {
+    dependencies = [ bitflags_0_9_1 glib_sys_0_4_0 gobject_sys_0_4_0 lazy_static_0_2_9 libc_0_2_33 ];
+    features = mkFeatures glib_0_3_1_features;
+  };
+  glib_0_3_1_features."v2_34".self_v2_38 = hasFeature (glib_0_3_1_features."v2_38" or {});
+  glib_0_3_1_features."v2_38".self_v2_40 = hasFeature (glib_0_3_1_features."v2_40" or {});
+  glib_0_3_1_features."v2_40".self_v2_44 = hasFeature (glib_0_3_1_features."v2_44" or {});
+  glib_0_3_1_features."v2_44".self_v2_46 = hasFeature (glib_0_3_1_features."v2_46" or {});
+  glib_0_3_1_features."v2_46".self_v2_48 = hasFeature (glib_0_3_1_features."v2_48" or {});
+  glib_0_3_1_features."v2_48".self_v2_50 = hasFeature (glib_0_3_1_features."v2_50" or {});
+  bitflags_0_9_1_features."default".from_glib_0_3_1__default = true;
+  glib_sys_0_4_0_features."v2_34".from_glib_0_3_1__v2_34 = hasFeature (glib_0_3_1_features."v2_34" or {});
+  glib_sys_0_4_0_features."v2_38".from_glib_0_3_1__v2_38 = hasFeature (glib_0_3_1_features."v2_38" or {});
+  glib_sys_0_4_0_features."v2_40".from_glib_0_3_1__v2_40 = hasFeature (glib_0_3_1_features."v2_40" or {});
+  glib_sys_0_4_0_features."v2_44".from_glib_0_3_1__v2_44 = hasFeature (glib_0_3_1_features."v2_44" or {});
+  glib_sys_0_4_0_features."v2_46".from_glib_0_3_1__v2_46 = hasFeature (glib_0_3_1_features."v2_46" or {});
+  glib_sys_0_4_0_features."v2_48".from_glib_0_3_1__v2_48 = hasFeature (glib_0_3_1_features."v2_48" or {});
+  glib_sys_0_4_0_features."v2_50".from_glib_0_3_1__v2_50 = hasFeature (glib_0_3_1_features."v2_50" or {});
+  glib_sys_0_4_0_features."default".from_glib_0_3_1__default = true;
+  gobject_sys_0_4_0_features."v2_34".from_glib_0_3_1__v2_34 = hasFeature (glib_0_3_1_features."v2_34" or {});
+  gobject_sys_0_4_0_features."v2_38".from_glib_0_3_1__v2_38 = hasFeature (glib_0_3_1_features."v2_38" or {});
+  gobject_sys_0_4_0_features."v2_44".from_glib_0_3_1__v2_44 = hasFeature (glib_0_3_1_features."v2_44" or {});
+  gobject_sys_0_4_0_features."v2_46".from_glib_0_3_1__v2_46 = hasFeature (glib_0_3_1_features."v2_46" or {});
+  gobject_sys_0_4_0_features."default".from_glib_0_3_1__default = true;
+  lazy_static_0_2_9_features."default".from_glib_0_3_1__default = true;
+  libc_0_2_33_features."default".from_glib_0_3_1__default = true;
+  glib_sys_0_4_0 = glib_sys_0_4_0_ rec {
+    dependencies = [ bitflags_0_9_1 libc_0_2_33 ];
+    buildDependencies = [ pkg_config_0_3_9 ];
+    features = mkFeatures glib_sys_0_4_0_features;
+  };
+  glib_sys_0_4_0_features."v2_34".self_v2_36 = hasFeature (glib_sys_0_4_0_features."v2_36" or {});
+  glib_sys_0_4_0_features."v2_36".self_v2_38 = hasFeature (glib_sys_0_4_0_features."v2_38" or {});
+  glib_sys_0_4_0_features."v2_38".self_v2_40 = hasFeature (glib_sys_0_4_0_features."v2_40" or {});
+  glib_sys_0_4_0_features."v2_40".self_v2_44 = hasFeature (glib_sys_0_4_0_features."v2_44" or {});
+  glib_sys_0_4_0_features."v2_44".self_v2_46 = hasFeature (glib_sys_0_4_0_features."v2_46" or {});
+  glib_sys_0_4_0_features."v2_46".self_v2_48 = hasFeature (glib_sys_0_4_0_features."v2_48" or {});
+  glib_sys_0_4_0_features."v2_48".self_v2_50 = hasFeature (glib_sys_0_4_0_features."v2_50" or {});
+  bitflags_0_9_1_features."default".from_glib_sys_0_4_0__default = true;
+  libc_0_2_33_features."default".from_glib_sys_0_4_0__default = true;
+  gobject_sys_0_4_0 = gobject_sys_0_4_0_ rec {
+    dependencies = [ bitflags_0_9_1 glib_sys_0_4_0 libc_0_2_33 ];
+    buildDependencies = [ pkg_config_0_3_9 ];
+    features = mkFeatures gobject_sys_0_4_0_features;
+  };
+  gobject_sys_0_4_0_features."v2_34".self_v2_36 = hasFeature (gobject_sys_0_4_0_features."v2_36" or {});
+  gobject_sys_0_4_0_features."v2_36".self_v2_38 = hasFeature (gobject_sys_0_4_0_features."v2_38" or {});
+  gobject_sys_0_4_0_features."v2_38".self_v2_42 = hasFeature (gobject_sys_0_4_0_features."v2_42" or {});
+  gobject_sys_0_4_0_features."v2_42".self_v2_44 = hasFeature (gobject_sys_0_4_0_features."v2_44" or {});
+  gobject_sys_0_4_0_features."v2_44".self_v2_46 = hasFeature (gobject_sys_0_4_0_features."v2_46" or {});
+  bitflags_0_9_1_features."default".from_gobject_sys_0_4_0__default = true;
+  glib_sys_0_4_0_features."default".from_gobject_sys_0_4_0__default = true;
+  libc_0_2_33_features."default".from_gobject_sys_0_4_0__default = true;
+  itoa_0_3_4 = itoa_0_3_4_ rec {
+    features = mkFeatures itoa_0_3_4_features;
+  };
+  itoa_0_3_4_features."".self = true;
   json_macro_0_1_1 = json_macro_0_1_1_ rec {
     dependencies = [ rustc_serialize_0_3_24 ];
   };
@@ -666,79 +803,85 @@ rec {
     buildDependencies = [ winapi_build_0_1_1 ];
   };
   winapi_0_2_8_features."default".from_kernel32_sys_0_2_2__default = true;
-  lazy_static_0_2_8 = lazy_static_0_2_8_ rec {
+  lazy_static_0_2_9 = lazy_static_0_2_9_ rec {
     dependencies = [];
-    features = mkFeatures lazy_static_0_2_8_features;
+    features = mkFeatures lazy_static_0_2_9_features;
   };
-  lazy_static_0_2_8_features."nightly".self_spin_no_std = hasFeature (lazy_static_0_2_8_features."spin_no_std" or {});
-  lazy_static_0_2_8_features."spin".self_spin_no_std = hasFeature (lazy_static_0_2_8_features."spin_no_std" or {});
-  spin_0_0_0_features."default".from_lazy_static_0_2_8__default = true;
-  libc_0_2_23 = libc_0_2_23_ rec {
-    features = mkFeatures libc_0_2_23_features;
+  lazy_static_0_2_9_features."nightly".self_spin_no_std = hasFeature (lazy_static_0_2_9_features."spin_no_std" or {});
+  lazy_static_0_2_9_features."spin".self_spin_no_std = hasFeature (lazy_static_0_2_9_features."spin_no_std" or {});
+  spin_0_0_0_features."default".from_lazy_static_0_2_9__default = true;
+  libc_0_2_33 = libc_0_2_33_ rec {
+    features = mkFeatures libc_0_2_33_features;
   };
-  libc_0_2_23_features."use_std".self_default = hasDefault libc_0_2_23_features;
+  libc_0_2_33_features."use_std".self_default = hasDefault libc_0_2_33_features;
   libloading_0_3_4 = libloading_0_3_4_ rec {
-    dependencies = [ lazy_static_0_2_8 ]
+    dependencies = [ lazy_static_0_2_9 ]
       ++ (if kernel == "windows" then [ kernel32_sys_0_2_2 winapi_0_2_8 ] else []);
     buildDependencies = [ target_build_utils_0_3_1 ];
   };
-  lazy_static_0_2_8_features."default".from_libloading_0_3_4__default = true;
+  lazy_static_0_2_9_features."default".from_libloading_0_3_4__default = true;
   kernel32_sys_0_2_2_features."default".from_libloading_0_3_4__default = true;
   winapi_0_2_8_features."default".from_libloading_0_3_4__default = true;
-  log_0_3_7 = log_0_3_7_ rec {
-    features = mkFeatures log_0_3_7_features;
+  libloading_0_4_2 = libloading_0_4_2_ rec {
+    dependencies = [ lazy_static_0_2_9 ]
+      ++ (if kernel == "windows" then [ kernel32_sys_0_2_2 winapi_0_2_8 ] else []);
   };
-  log_0_3_7_features."use_std".self_default = hasDefault log_0_3_7_features;
-  lua52_sys_0_0_4 = lua52_sys_0_0_4_ rec {
-    dependencies = [ libc_0_2_23 ];
-    buildDependencies = [ gcc_0_3_46 pkg_config_0_3_9 ];
+  lazy_static_0_2_9_features."default".from_libloading_0_4_2__default = true;
+  kernel32_sys_0_2_2_features."default".from_libloading_0_4_2__default = true;
+  winapi_0_2_8_features."default".from_libloading_0_4_2__default = true;
+  log_0_3_8 = log_0_3_8_ rec {
+    features = mkFeatures log_0_3_8_features;
   };
-  libc_0_2_23_features."default".from_lua52_sys_0_0_4__default = true;
+  log_0_3_8_features."use_std".self_default = hasDefault log_0_3_8_features;
   memchr_0_1_11 = memchr_0_1_11_ rec {
-    dependencies = [ libc_0_2_23 ];
+    dependencies = [ libc_0_2_33 ];
   };
-  libc_0_2_23_features."default".from_memchr_0_1_11__default = true;
+  libc_0_2_33_features."default".from_memchr_0_1_11__default = true;
   nix_0_6_0 = nix_0_6_0_ rec {
-    dependencies = [ bitflags_0_4_0 cfg_if_0_1_0 libc_0_2_23 void_1_0_2 ];
+    dependencies = [ bitflags_0_4_0 cfg_if_0_1_2 libc_0_2_33 void_1_0_2 ];
     buildDependencies = [ rustc_version_0_1_7 semver_0_1_20 ];
     features = mkFeatures nix_0_6_0_features;
   };
   nix_0_6_0_features."".self = true;
   bitflags_0_4_0_features."default".from_nix_0_6_0__default = true;
-  cfg_if_0_1_0_features."default".from_nix_0_6_0__default = true;
-  libc_0_2_23_features."default".from_nix_0_6_0__default = true;
+  cfg_if_0_1_2_features."default".from_nix_0_6_0__default = true;
+  libc_0_2_33_features."default".from_nix_0_6_0__default = true;
   void_1_0_2_features."default".from_nix_0_6_0__default = true;
-  nix_0_8_1 = nix_0_8_1_ rec {
-    dependencies = [ bitflags_0_7_0 cfg_if_0_1_0 libc_0_2_23 void_1_0_2 ];
-    features = mkFeatures nix_0_8_1_features;
-  };
-  nix_0_8_1_features."".self = true;
-  bitflags_0_7_0_features."default".from_nix_0_8_1__default = true;
-  cfg_if_0_1_0_features."default".from_nix_0_8_1__default = true;
-  libc_0_2_23_features."default".from_nix_0_8_1__default = true;
-  void_1_0_2_features."default".from_nix_0_8_1__default = true;
-  num_traits_0_1_37 = num_traits_0_1_37_ rec {};
-  ordermap_0_2_10 = ordermap_0_2_10_ rec {
-    features = mkFeatures ordermap_0_2_10_features;
-  };
-  ordermap_0_2_10_features."".self = true;
-  petgraph_0_4_5 = petgraph_0_4_5_ rec {
-    dependencies = [ fixedbitset_0_1_6 ordermap_0_2_10 ]
-      ++ (if lib.lists.any (x: x == "ordermap") features then [ordermap_0_2_10] else []);
-    features = mkFeatures petgraph_0_4_5_features;
-  };
-  petgraph_0_4_5_features."".self = true;
-  petgraph_0_4_5_features."unstable".self_all = hasFeature (petgraph_0_4_5_features."all" or {});
-  petgraph_0_4_5_features."quickcheck".self_all = hasFeature (petgraph_0_4_5_features."all" or {});
-  petgraph_0_4_5_features."stable_graph".self_all = hasFeature (petgraph_0_4_5_features."all" or {});
-  petgraph_0_4_5_features."graphmap".self_all = hasFeature (petgraph_0_4_5_features."all" or {});
-  petgraph_0_4_5_features."graphmap".self_default = hasDefault petgraph_0_4_5_features;
-  petgraph_0_4_5_features."stable_graph".self_default = hasDefault petgraph_0_4_5_features;
-  petgraph_0_4_5_features."ordermap".self_graphmap = hasFeature (petgraph_0_4_5_features."graphmap" or {});
-  petgraph_0_4_5_features."generate".self_unstable = hasFeature (petgraph_0_4_5_features."unstable" or {});
-  fixedbitset_0_1_6_features."default".from_petgraph_0_4_5__default = true;
-  ordermap_0_2_10_features."default".from_petgraph_0_4_5__default = true;
-  quickcheck_0_0_0_features."default".from_petgraph_0_4_5__default = false;
+  nix_0_9_0 = nix_0_9_0_ rec {
+    dependencies = [ bitflags_0_9_1 cfg_if_0_1_2 libc_0_2_33 void_1_0_2 ];
+  };
+  bitflags_0_9_1_features."default".from_nix_0_9_0__default = true;
+  cfg_if_0_1_2_features."default".from_nix_0_9_0__default = true;
+  libc_0_2_33_features."default".from_nix_0_9_0__default = true;
+  void_1_0_2_features."default".from_nix_0_9_0__default = true;
+  num_traits_0_1_40 = num_traits_0_1_40_ rec {};
+  ordermap_0_3_0 = ordermap_0_3_0_ rec {
+    dependencies = [];
+    features = mkFeatures ordermap_0_3_0_features;
+  };
+  ordermap_0_3_0_features."serde".self_serde-1 = hasFeature (ordermap_0_3_0_features."serde-1" or {});
+  serde_0_0_0_features."default".from_ordermap_0_3_0__default = true;
+  petgraph_0_4_10 = petgraph_0_4_10_ rec {
+    dependencies = [ fixedbitset_0_1_8 ordermap_0_3_0 ]
+      ++ (if lib.lists.any (x: x == "ordermap") features then [ordermap_0_3_0] else []);
+    features = mkFeatures petgraph_0_4_10_features;
+  };
+  petgraph_0_4_10_features."".self = true;
+  petgraph_0_4_10_features."unstable".self_all = hasFeature (petgraph_0_4_10_features."all" or {});
+  petgraph_0_4_10_features."quickcheck".self_all = hasFeature (petgraph_0_4_10_features."all" or {});
+  petgraph_0_4_10_features."stable_graph".self_all = hasFeature (petgraph_0_4_10_features."all" or {});
+  petgraph_0_4_10_features."graphmap".self_all = hasFeature (petgraph_0_4_10_features."all" or {});
+  petgraph_0_4_10_features."graphmap".self_default = hasDefault petgraph_0_4_10_features;
+  petgraph_0_4_10_features."stable_graph".self_default = hasDefault petgraph_0_4_10_features;
+  petgraph_0_4_10_features."ordermap".self_graphmap = hasFeature (petgraph_0_4_10_features."graphmap" or {});
+  petgraph_0_4_10_features."serde".self_serde-1 = hasFeature (petgraph_0_4_10_features."serde-1" or {});
+  petgraph_0_4_10_features."serde_derive".self_serde-1 = hasFeature (petgraph_0_4_10_features."serde-1" or {});
+  petgraph_0_4_10_features."generate".self_unstable = hasFeature (petgraph_0_4_10_features."unstable" or {});
+  fixedbitset_0_1_8_features."default".from_petgraph_0_4_10__default = true;
+  ordermap_0_3_0_features."default".from_petgraph_0_4_10__default = true;
+  quickcheck_0_0_0_features."default".from_petgraph_0_4_10__default = false;
+  serde_0_0_0_features."default".from_petgraph_0_4_10__default = true;
+  serde_derive_0_0_0_features."default".from_petgraph_0_4_10__default = true;
   phf_0_7_21 = phf_0_7_21_ rec {
     dependencies = [ phf_shared_0_7_21 ];
     features = mkFeatures phf_0_7_21_features;
@@ -753,10 +896,10 @@ rec {
   phf_generator_0_7_21_features."default".from_phf_codegen_0_7_21__default = true;
   phf_shared_0_7_21_features."default".from_phf_codegen_0_7_21__default = true;
   phf_generator_0_7_21 = phf_generator_0_7_21_ rec {
-    dependencies = [ phf_shared_0_7_21 rand_0_3_15 ];
+    dependencies = [ phf_shared_0_7_21 rand_0_3_18 ];
   };
   phf_shared_0_7_21_features."default".from_phf_generator_0_7_21__default = true;
-  rand_0_3_15_features."default".from_phf_generator_0_7_21__default = true;
+  rand_0_3_18_features."default".from_phf_generator_0_7_21__default = true;
   phf_shared_0_7_21 = phf_shared_0_7_21_ rec {
     dependencies = [ siphasher_0_2_2 ];
     features = mkFeatures phf_shared_0_7_21_features;
@@ -765,10 +908,14 @@ rec {
   siphasher_0_2_2_features."default".from_phf_shared_0_7_21__default = true;
   unicase_0_0_0_features."default".from_phf_shared_0_7_21__default = true;
   pkg_config_0_3_9 = pkg_config_0_3_9_ rec {};
-  rand_0_3_15 = rand_0_3_15_ rec {
-    dependencies = [ libc_0_2_23 ];
+  rand_0_3_18 = rand_0_3_18_ rec {
+    dependencies = [ libc_0_2_33 ]
+      ++ (if kernel == "fuchsia" then [ fuchsia_zircon_0_2_1 ] else []);
+    features = mkFeatures rand_0_3_18_features;
   };
-  libc_0_2_23_features."default".from_rand_0_3_15__default = true;
+  rand_0_3_18_features."i128_support".self_nightly = hasFeature (rand_0_3_18_features."nightly" or {});
+  libc_0_2_33_features."default".from_rand_0_3_18__default = true;
+  fuchsia_zircon_0_2_1_features."default".from_rand_0_3_18__default = true;
   regex_0_1_80 = regex_0_1_80_ rec {
     dependencies = [ aho_corasick_0_5_3 memchr_0_1_11 regex_syntax_0_3_9 thread_local_0_2_7 utf8_ranges_0_1_3 ];
     features = mkFeatures regex_0_1_80_features;
@@ -781,22 +928,31 @@ rec {
   thread_local_0_2_7_features."default".from_regex_0_1_80__default = true;
   utf8_ranges_0_1_3_features."default".from_regex_0_1_80__default = true;
   regex_syntax_0_3_9 = regex_syntax_0_3_9_ rec {};
+  rlua_0_9_7 = rlua_0_9_7_ rec {
+    dependencies = [ libc_0_2_33 ];
+    buildDependencies = [ gcc_0_3_54 ]
+      ++ (if lib.lists.any (x: x == "gcc") features then [gcc_0_3_54] else []);
+    features = mkFeatures rlua_0_9_7_features;
+  };
+  rlua_0_9_7_features."gcc".self_builtin-lua = hasFeature (rlua_0_9_7_features."builtin-lua" or {});
+  rlua_0_9_7_features."builtin-lua".self_default = hasDefault rlua_0_9_7_features;
+  libc_0_2_33_features."default".from_rlua_0_9_7__default = true;
   rustc_serialize_0_3_24 = rustc_serialize_0_3_24_ rec {};
   rustc_version_0_1_7 = rustc_version_0_1_7_ rec {
     dependencies = [ semver_0_1_20 ];
   };
   semver_0_1_20_features."default".from_rustc_version_0_1_7__default = true;
-  rustwlc_0_6_2 = rustwlc_0_6_2_ rec {
-    dependencies = [ bitflags_0_7_0 libc_0_2_23 wayland_sys_0_6_0 ]
+  rustwlc_0_7_0 = rustwlc_0_7_0_ rec {
+    dependencies = [ bitflags_0_7_0 libc_0_2_33 wayland_sys_0_6_0 ]
       ++ (if lib.lists.any (x: x == "wayland-sys") features then [wayland_sys_0_6_0] else []);
-    features = mkFeatures rustwlc_0_6_2_features;
-  };
-  rustwlc_0_6_2_features."".self = true;
-  rustwlc_0_6_2_features."wayland-sys".self_wlc-wayland = hasFeature (rustwlc_0_6_2_features."wlc-wayland" or {});
-  bitflags_0_7_0_features."default".from_rustwlc_0_6_2__default = true;
-  libc_0_2_23_features."default".from_rustwlc_0_6_2__default = true;
-  wayland_sys_0_6_0_features."server".from_rustwlc_0_6_2 = true;
-  wayland_sys_0_6_0_features."default".from_rustwlc_0_6_2__default = true;
+    features = mkFeatures rustwlc_0_7_0_features;
+  };
+  rustwlc_0_7_0_features."".self = true;
+  rustwlc_0_7_0_features."wayland-sys".self_wlc-wayland = hasFeature (rustwlc_0_7_0_features."wlc-wayland" or {});
+  bitflags_0_7_0_features."default".from_rustwlc_0_7_0__default = true;
+  libc_0_2_33_features."default".from_rustwlc_0_7_0__default = true;
+  wayland_sys_0_6_0_features."server".from_rustwlc_0_7_0 = true;
+  wayland_sys_0_6_0_features."default".from_rustwlc_0_7_0__default = true;
   semver_0_1_20 = semver_0_1_20_ rec {};
   serde_0_9_15 = serde_0_9_15_ rec {
     dependencies = [];
@@ -811,14 +967,14 @@ rec {
   serde_0_9_15_features."std".self_unstable-testing = hasFeature (serde_0_9_15_features."unstable-testing" or {});
   serde_derive_0_0_0_features."default".from_serde_0_9_15__default = true;
   serde_json_0_9_10 = serde_json_0_9_10_ rec {
-    dependencies = [ dtoa_0_4_1 itoa_0_3_1 num_traits_0_1_37 serde_0_9_15 ];
+    dependencies = [ dtoa_0_4_2 itoa_0_3_4 num_traits_0_1_40 serde_0_9_15 ];
     features = mkFeatures serde_json_0_9_10_features;
   };
   serde_json_0_9_10_features."linked-hash-map".self_preserve_order = hasFeature (serde_json_0_9_10_features."preserve_order" or {});
-  dtoa_0_4_1_features."default".from_serde_json_0_9_10__default = true;
-  itoa_0_3_1_features."default".from_serde_json_0_9_10__default = true;
+  dtoa_0_4_2_features."default".from_serde_json_0_9_10__default = true;
+  itoa_0_3_4_features."default".from_serde_json_0_9_10__default = true;
   linked_hash_map_0_0_0_features."default".from_serde_json_0_9_10__default = true;
-  num_traits_0_1_37_features."default".from_serde_json_0_9_10__default = true;
+  num_traits_0_1_40_features."default".from_serde_json_0_9_10__default = true;
   serde_0_9_15_features."default".from_serde_json_0_9_10__default = true;
   siphasher_0_2_2 = siphasher_0_2_2_ rec {
     dependencies = [];
@@ -835,24 +991,25 @@ rec {
   phf_0_7_21_features."default".from_target_build_utils_0_3_1__default = true;
   serde_json_0_9_10_features."default".from_target_build_utils_0_3_1__default = true;
   thread_id_2_0_0 = thread_id_2_0_0_ rec {
-    dependencies = [ kernel32_sys_0_2_2 libc_0_2_23 ];
+    dependencies = [ kernel32_sys_0_2_2 libc_0_2_33 ];
   };
   kernel32_sys_0_2_2_features."default".from_thread_id_2_0_0__default = true;
-  libc_0_2_23_features."default".from_thread_id_2_0_0__default = true;
+  libc_0_2_33_features."default".from_thread_id_2_0_0__default = true;
   thread_local_0_2_7 = thread_local_0_2_7_ rec {
     dependencies = [ thread_id_2_0_0 ];
   };
   thread_id_2_0_0_features."default".from_thread_local_0_2_7__default = true;
+  token_store_0_1_2 = token_store_0_1_2_ rec {};
   utf8_ranges_0_1_3 = utf8_ranges_0_1_3_ rec {};
   uuid_0_3_1 = uuid_0_3_1_ rec {
-    dependencies = [ rand_0_3_15 rustc_serialize_0_3_24 ]
-      ++ (if lib.lists.any (x: x == "rand") features then [rand_0_3_15] else [])      ++ (if lib.lists.any (x: x == "rustc-serialize") features then [rustc_serialize_0_3_24] else []);
+    dependencies = [ rand_0_3_18 rustc_serialize_0_3_24 ]
+      ++ (if lib.lists.any (x: x == "rand") features then [rand_0_3_18] else [])      ++ (if lib.lists.any (x: x == "rustc-serialize") features then [rustc_serialize_0_3_24] else []);
     features = mkFeatures uuid_0_3_1_features;
   };
   uuid_0_3_1_features."".self = true;
   uuid_0_3_1_features."rand".self_v4 = hasFeature (uuid_0_3_1_features."v4" or {});
   uuid_0_3_1_features."sha1".self_v5 = hasFeature (uuid_0_3_1_features."v5" or {});
-  rand_0_3_15_features."default".from_uuid_0_3_1__default = true;
+  rand_0_3_18_features."default".from_uuid_0_3_1__default = true;
   rustc_serialize_0_3_24_features."default".from_uuid_0_3_1__default = true;
   serde_0_0_0_features."default".from_uuid_0_3_1__default = true;
   sha1_0_0_0_features."default".from_uuid_0_3_1__default = true;
@@ -860,54 +1017,59 @@ rec {
     features = mkFeatures void_1_0_2_features;
   };
   void_1_0_2_features."std".self_default = hasDefault void_1_0_2_features;
-  way_cooler_0_6_2 = way_cooler_0_6_2_ rec {
-    dependencies = [ bitflags_0_7_0 cairo_rs_0_1_3 dbus_0_4_1 dbus_macros_0_0_6 env_logger_0_3_5 getopts_0_2_14 hlua_0_1_9 json_macro_0_1_1 lazy_static_0_2_8 log_0_3_7 nix_0_6_0 petgraph_0_4_5 rustc_serialize_0_3_24 rustwlc_0_6_2 uuid_0_3_1 wayland_server_0_9_4 wayland_sys_0_9_4 ];
-    buildDependencies = [ wayland_scanner_0_9_4 ];
-    features = mkFeatures way_cooler_0_6_2_features;
-  };
-  way_cooler_0_6_2_features."".self = true;
-  bitflags_0_7_0_features."default".from_way_cooler_0_6_2__default = true;
-  cairo_rs_0_1_3_features."default".from_way_cooler_0_6_2__default = true;
-  dbus_0_4_1_features."default".from_way_cooler_0_6_2__default = true;
-  dbus_macros_0_0_6_features."default".from_way_cooler_0_6_2__default = true;
-  env_logger_0_3_5_features."default".from_way_cooler_0_6_2__default = true;
-  getopts_0_2_14_features."default".from_way_cooler_0_6_2__default = true;
-  hlua_0_1_9_features."default".from_way_cooler_0_6_2__default = true;
-  json_macro_0_1_1_features."default".from_way_cooler_0_6_2__default = true;
-  lazy_static_0_2_8_features."default".from_way_cooler_0_6_2__default = true;
-  log_0_3_7_features."default".from_way_cooler_0_6_2__default = true;
-  nix_0_6_0_features."default".from_way_cooler_0_6_2__default = true;
-  petgraph_0_4_5_features."default".from_way_cooler_0_6_2__default = true;
-  rustc_serialize_0_3_24_features."default".from_way_cooler_0_6_2__default = true;
-  rustwlc_0_6_2_features."wlc-wayland".from_way_cooler_0_6_2 = true;
-  rustwlc_0_6_2_features."static-wlc".from_way_cooler_0_6_2__static-wlc = hasFeature (way_cooler_0_6_2_features."static-wlc" or {});
-  rustwlc_0_6_2_features."default".from_way_cooler_0_6_2__default = true;
-  uuid_0_3_1_features."v4".from_way_cooler_0_6_2 = true;
-  uuid_0_3_1_features."rustc-serialize".from_way_cooler_0_6_2 = true;
-  uuid_0_3_1_features."default".from_way_cooler_0_6_2__default = true;
-  wayland_server_0_9_4_features."default".from_way_cooler_0_6_2__default = true;
-  wayland_sys_0_9_4_features."client".from_way_cooler_0_6_2 = true;
-  wayland_sys_0_9_4_features."dlopen".from_way_cooler_0_6_2 = true;
-  wayland_sys_0_9_4_features."default".from_way_cooler_0_6_2__default = true;
-  wayland_scanner_0_9_4 = wayland_scanner_0_9_4_ rec {
-    dependencies = [ xml_rs_0_3_6 ];
-  };
-  xml_rs_0_3_6_features."default".from_wayland_scanner_0_9_4__default = true;
-  wayland_server_0_9_4 = wayland_server_0_9_4_ rec {
-    dependencies = [ bitflags_0_7_0 libc_0_2_23 nix_0_8_1 wayland_sys_0_9_4 ];
-    buildDependencies = [ wayland_scanner_0_9_4 ];
-    features = mkFeatures wayland_server_0_9_4_features;
-  };
-  wayland_server_0_9_4_features."".self = true;
-  bitflags_0_7_0_features."default".from_wayland_server_0_9_4__default = true;
-  libc_0_2_23_features."default".from_wayland_server_0_9_4__default = true;
-  nix_0_8_1_features."default".from_wayland_server_0_9_4__default = true;
-  wayland_sys_0_9_4_features."server".from_wayland_server_0_9_4 = true;
-  wayland_sys_0_9_4_features."dlopen".from_wayland_server_0_9_4__dlopen = hasFeature (wayland_server_0_9_4_features."dlopen" or {});
-  wayland_sys_0_9_4_features."default".from_wayland_server_0_9_4__default = true;
+  way_cooler_0_7_0 = way_cooler_0_7_0_ rec {
+    dependencies = [ bitflags_0_7_0 cairo_rs_0_2_0 dbus_0_4_1 dbus_macros_0_0_6 env_logger_0_3_5 gdk_pixbuf_0_2_0 getopts_0_2_15 glib_0_3_1 json_macro_0_1_1 lazy_static_0_2_9 log_0_3_8 nix_0_6_0 petgraph_0_4_10 rlua_0_9_7 rustc_serialize_0_3_24 rustwlc_0_7_0 uuid_0_3_1 wayland_server_0_12_2 wayland_sys_0_12_2 xcb_0_8_1 ];
+    buildDependencies = [ wayland_scanner_0_12_2 ];
+    features = mkFeatures way_cooler_0_7_0_features;
+  };
+  way_cooler_0_7_0_features."".self = true;
+  bitflags_0_7_0_features."default".from_way_cooler_0_7_0__default = true;
+  cairo_rs_0_2_0_features."default".from_way_cooler_0_7_0__default = true;
+  dbus_0_4_1_features."default".from_way_cooler_0_7_0__default = true;
+  dbus_macros_0_0_6_features."default".from_way_cooler_0_7_0__default = true;
+  env_logger_0_3_5_features."default".from_way_cooler_0_7_0__default = true;
+  gdk_pixbuf_0_2_0_features."default".from_way_cooler_0_7_0__default = true;
+  getopts_0_2_15_features."default".from_way_cooler_0_7_0__default = true;
+  glib_0_3_1_features."default".from_way_cooler_0_7_0__default = true;
+  json_macro_0_1_1_features."default".from_way_cooler_0_7_0__default = true;
+  lazy_static_0_2_9_features."default".from_way_cooler_0_7_0__default = true;
+  log_0_3_8_features."default".from_way_cooler_0_7_0__default = true;
+  nix_0_6_0_features."default".from_way_cooler_0_7_0__default = true;
+  petgraph_0_4_10_features."default".from_way_cooler_0_7_0__default = true;
+  rlua_0_9_7_features."builtin-lua".from_way_cooler_0_7_0__builtin-lua = hasFeature (way_cooler_0_7_0_features."builtin-lua" or {});
+  rlua_0_9_7_features."default".from_way_cooler_0_7_0__default = false;
+  rustc_serialize_0_3_24_features."default".from_way_cooler_0_7_0__default = true;
+  rustwlc_0_7_0_features."wlc-wayland".from_way_cooler_0_7_0 = true;
+  rustwlc_0_7_0_features."static-wlc".from_way_cooler_0_7_0__static-wlc = hasFeature (way_cooler_0_7_0_features."static-wlc" or {});
+  rustwlc_0_7_0_features."default".from_way_cooler_0_7_0__default = true;
+  uuid_0_3_1_features."v4".from_way_cooler_0_7_0 = true;
+  uuid_0_3_1_features."rustc-serialize".from_way_cooler_0_7_0 = true;
+  uuid_0_3_1_features."default".from_way_cooler_0_7_0__default = true;
+  wayland_server_0_12_2_features."default".from_way_cooler_0_7_0__default = true;
+  wayland_sys_0_12_2_features."client".from_way_cooler_0_7_0 = true;
+  wayland_sys_0_12_2_features."dlopen".from_way_cooler_0_7_0 = true;
+  wayland_sys_0_12_2_features."default".from_way_cooler_0_7_0__default = true;
+  xcb_0_8_1_features."default".from_way_cooler_0_7_0__default = true;
+  wayland_scanner_0_12_2 = wayland_scanner_0_12_2_ rec {
+    dependencies = [ xml_rs_0_7_0 ];
+  };
+  xml_rs_0_7_0_features."default".from_wayland_scanner_0_12_2__default = true;
+  wayland_server_0_12_2 = wayland_server_0_12_2_ rec {
+    dependencies = [ bitflags_1_0_1 libc_0_2_33 nix_0_9_0 token_store_0_1_2 wayland_sys_0_12_2 ];
+    buildDependencies = [ wayland_scanner_0_12_2 ];
+    features = mkFeatures wayland_server_0_12_2_features;
+  };
+  wayland_server_0_12_2_features."".self = true;
+  bitflags_1_0_1_features."default".from_wayland_server_0_12_2__default = true;
+  libc_0_2_33_features."default".from_wayland_server_0_12_2__default = true;
+  nix_0_9_0_features."default".from_wayland_server_0_12_2__default = true;
+  token_store_0_1_2_features."default".from_wayland_server_0_12_2__default = true;
+  wayland_sys_0_12_2_features."server".from_wayland_server_0_12_2 = true;
+  wayland_sys_0_12_2_features."dlopen".from_wayland_server_0_12_2__dlopen = hasFeature (wayland_server_0_12_2_features."dlopen" or {});
+  wayland_sys_0_12_2_features."default".from_wayland_server_0_12_2__default = true;
   wayland_sys_0_6_0 = wayland_sys_0_6_0_ rec {
-    dependencies = [ dlib_0_3_1 libc_0_2_23 ]
-      ++ (if lib.lists.any (x: x == "libc") features then [libc_0_2_23] else []);
+    dependencies = [ dlib_0_3_1 libc_0_2_33 ]
+      ++ (if lib.lists.any (x: x == "libc") features then [libc_0_2_33] else []);
     features = mkFeatures wayland_sys_0_6_0_features;
   };
   wayland_sys_0_6_0_features."".self = true;
@@ -916,23 +1078,81 @@ rec {
   dlib_0_3_1_features."dlopen".from_wayland_sys_0_6_0__dlopen = hasFeature (wayland_sys_0_6_0_features."dlopen" or {});
   dlib_0_3_1_features."default".from_wayland_sys_0_6_0__default = true;
   lazy_static_0_0_0_features."default".from_wayland_sys_0_6_0__default = true;
-  libc_0_2_23_features."default".from_wayland_sys_0_6_0__default = true;
-  wayland_sys_0_9_4 = wayland_sys_0_9_4_ rec {
-    dependencies = [ dlib_0_3_1 lazy_static_0_2_8 libc_0_2_23 ]
-      ++ (if lib.lists.any (x: x == "lazy_static") features then [lazy_static_0_2_8] else [])      ++ (if lib.lists.any (x: x == "libc") features then [libc_0_2_23] else []);
-    features = mkFeatures wayland_sys_0_9_4_features;
-  };
-  wayland_sys_0_9_4_features."".self = true;
-  wayland_sys_0_9_4_features."lazy_static".self_dlopen = hasFeature (wayland_sys_0_9_4_features."dlopen" or {});
-  wayland_sys_0_9_4_features."libc".self_server = hasFeature (wayland_sys_0_9_4_features."server" or {});
-  dlib_0_3_1_features."dlopen".from_wayland_sys_0_9_4__dlopen = hasFeature (wayland_sys_0_9_4_features."dlopen" or {});
-  dlib_0_3_1_features."default".from_wayland_sys_0_9_4__default = true;
-  lazy_static_0_2_8_features."default".from_wayland_sys_0_9_4__default = true;
-  libc_0_2_23_features."default".from_wayland_sys_0_9_4__default = true;
+  libc_0_2_33_features."default".from_wayland_sys_0_6_0__default = true;
+  wayland_sys_0_9_10 = wayland_sys_0_9_10_ rec {
+    dependencies = [ dlib_0_3_1 lazy_static_0_2_9 libc_0_2_33 ]
+      ++ (if lib.lists.any (x: x == "lazy_static") features then [lazy_static_0_2_9] else [])      ++ (if lib.lists.any (x: x == "libc") features then [libc_0_2_33] else []);
+    features = mkFeatures wayland_sys_0_9_10_features;
+  };
+  wayland_sys_0_9_10_features."".self = true;
+  wayland_sys_0_9_10_features."lazy_static".self_dlopen = hasFeature (wayland_sys_0_9_10_features."dlopen" or {});
+  wayland_sys_0_9_10_features."libc".self_server = hasFeature (wayland_sys_0_9_10_features."server" or {});
+  dlib_0_3_1_features."dlopen".from_wayland_sys_0_9_10__dlopen = hasFeature (wayland_sys_0_9_10_features."dlopen" or {});
+  dlib_0_3_1_features."default".from_wayland_sys_0_9_10__default = true;
+  lazy_static_0_2_9_features."default".from_wayland_sys_0_9_10__default = true;
+  libc_0_2_33_features."default".from_wayland_sys_0_9_10__default = true;
+  wayland_sys_0_12_2 = wayland_sys_0_12_2_ rec {
+    dependencies = [ dlib_0_4_0 lazy_static_0_2_9 libc_0_2_33 ]
+      ++ (if lib.lists.any (x: x == "lazy_static") features then [lazy_static_0_2_9] else [])      ++ (if lib.lists.any (x: x == "libc") features then [libc_0_2_33] else []);
+    features = mkFeatures wayland_sys_0_12_2_features;
+  };
+  wayland_sys_0_12_2_features."".self = true;
+  wayland_sys_0_12_2_features."lazy_static".self_dlopen = hasFeature (wayland_sys_0_12_2_features."dlopen" or {});
+  wayland_sys_0_12_2_features."libc".self_server = hasFeature (wayland_sys_0_12_2_features."server" or {});
+  dlib_0_4_0_features."dlopen".from_wayland_sys_0_12_2__dlopen = hasFeature (wayland_sys_0_12_2_features."dlopen" or {});
+  dlib_0_4_0_features."default".from_wayland_sys_0_12_2__default = true;
+  lazy_static_0_2_9_features."default".from_wayland_sys_0_12_2__default = true;
+  libc_0_2_33_features."default".from_wayland_sys_0_12_2__default = true;
   winapi_0_2_8 = winapi_0_2_8_ rec {};
   winapi_build_0_1_1 = winapi_build_0_1_1_ rec {};
-  xml_rs_0_3_6 = xml_rs_0_3_6_ rec {
-    dependencies = [ bitflags_0_7_0 ];
+  xcb_0_8_1 = xcb_0_8_1_ rec {
+    dependencies = [ libc_0_2_33 log_0_3_8 ];
+    buildDependencies = [ libc_0_2_33 ];
+    features = mkFeatures xcb_0_8_1_features;
+  };
+  xcb_0_8_1_features."xfixes".self_composite = hasFeature (xcb_0_8_1_features."composite" or {});
+  xcb_0_8_1_features."xfixes".self_damage = hasFeature (xcb_0_8_1_features."damage" or {});
+  xcb_0_8_1_features."thread".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."composite".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."damage".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."dpms".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."dri2".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."dri3".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."glx".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."randr".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."record".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."render".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."res".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."screensaver".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."shape".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."shm".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."xevie".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."xf86dri".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."xfixes".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."xinerama".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."xkb".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."xprint".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."xselinux".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."xtest".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."xvmc".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."xv".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."xlib_xcb".self_debug_all = hasFeature (xcb_0_8_1_features."debug_all" or {});
+  xcb_0_8_1_features."render".self_present = hasFeature (xcb_0_8_1_features."present" or {});
+  xcb_0_8_1_features."xfixes".self_present = hasFeature (xcb_0_8_1_features."present" or {});
+  xcb_0_8_1_features."sync".self_present = hasFeature (xcb_0_8_1_features."present" or {});
+  xcb_0_8_1_features."render".self_randr = hasFeature (xcb_0_8_1_features."randr" or {});
+  xcb_0_8_1_features."render".self_xfixes = hasFeature (xcb_0_8_1_features."xfixes" or {});
+  xcb_0_8_1_features."shape".self_xfixes = hasFeature (xcb_0_8_1_features."xfixes" or {});
+  xcb_0_8_1_features."xfixes".self_xinput = hasFeature (xcb_0_8_1_features."xinput" or {});
+  xcb_0_8_1_features."shm".self_xv = hasFeature (xcb_0_8_1_features."xv" or {});
+  xcb_0_8_1_features."xv".self_xvmc = hasFeature (xcb_0_8_1_features."xvmc" or {});
+  libc_0_2_33_features."default".from_xcb_0_8_1__default = true;
+  log_0_3_8_features."default".from_xcb_0_8_1__default = true;
+  x11_0_0_0_features."xlib".from_xcb_0_8_1 = true;
+  x11_0_0_0_features."xlib".from_xcb_0_8_1__xlib_xcb = hasFeature (xcb_0_8_1_features."xlib_xcb" or {});
+  x11_0_0_0_features."default".from_xcb_0_8_1__default = true;
+  xml_rs_0_7_0 = xml_rs_0_7_0_ rec {
+    dependencies = [ bitflags_1_0_1 ];
   };
-  bitflags_0_7_0_features."default".from_xml_rs_0_3_6__default = true;
+  bitflags_1_0_1_features."default".from_xml_rs_0_7_0__default = true;
 }
diff --git a/pkgs/applications/window-managers/way-cooler/wc-bg.nix b/pkgs/applications/window-managers/way-cooler/wc-bg.nix
index 50e2bf837348..86fc4681a664 100644
--- a/pkgs/applications/window-managers/way-cooler/wc-bg.nix
+++ b/pkgs/applications/window-managers/way-cooler/wc-bg.nix
@@ -25,18 +25,11 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1vcd8m2hglrdi4zmqnkkz5zy3c73ifgii245k7vj6qr5dzpn9hij";
       inherit dependencies buildDependencies features;
     };
-    atty_0_2_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    atty_0_2_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "atty";
-      version = "0.2.2";
+      version = "0.2.3";
       authors = [ "softprops <d.tangren@gmail.com>" ];
-      sha256 = "05c6jvrxljp4s1aycgq2z3y56f7f5yvc56v25cqlmpc1qx65z7ba";
-      inherit dependencies buildDependencies features;
-    };
-    bitflags_0_6_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "bitflags";
-      version = "0.6.0";
-      authors = [ "The Rust Project Developers" ];
-      sha256 = "1znq4b770mdp3kdj9yz199ylc2pmf8l5j2f281jjrcfhg1mm22h6";
+      sha256 = "0zl0cjfgarp5y78nd755lpki5bbkj4hgmi88v265m543yg29i88f";
       inherit dependencies buildDependencies features;
     };
     bitflags_0_7_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -46,11 +39,11 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1hr72xg5slm0z4pxs2hiy4wcyx3jva70h58b7mid8l0a4c8f7gn5";
       inherit dependencies buildDependencies features;
     };
-    bitflags_0_8_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    bitflags_0_9_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "bitflags";
-      version = "0.8.2";
+      version = "0.9.1";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "0whaj3969ysqxzk620sk1isvq6vh85516f2fplvqjrw3syz44sb2";
+      sha256 = "18h073l5jd88rx4qdr95fjddr9rk79pb1aqnshzdnw16cfmb9rws";
       inherit dependencies buildDependencies features;
     };
     byteorder_0_5_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -60,18 +53,32 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0zsr6b0m0yl5c0yy92nq7srfpczd1dx1xqcx3rlm5fbl8si9clqx";
       inherit dependencies buildDependencies features;
     };
-    byteorder_1_0_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    byteorder_1_1_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "byteorder";
-      version = "1.0.0";
+      version = "1.1.0";
       authors = [ "Andrew Gallant <jamslam@gmail.com>" ];
-      sha256 = "14pdnds4517vcpablc51vv76hvc3glnpkpbb7qdil591q7lyb0m1";
+      sha256 = "1i2n0161jm00zvzh4bncgv9zrwa6ydbxdn5j4bx0wwn7rvi9zycp";
+      inherit dependencies buildDependencies features;
+    };
+    cc_1_0_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "cc";
+      version = "1.0.0";
+      authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
+      sha256 = "1s5ha0k6cdy1049a5kpzvhnjc9hjvi18zrcr5dmbqpd03ag751g1";
       inherit dependencies buildDependencies features;
     };
-    clap_2_23_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    clap_2_26_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "clap";
-      version = "2.23.2";
+      version = "2.26.2";
       authors = [ "Kevin K. <kbknapp@gmail.com>" ];
-      sha256 = "1sfc2h9sn4k3vkgqxwk2mhl75f0i9gl3ncl7d2y7plhp18k5nlrs";
+      sha256 = "0njvc0b7m11yym25jrr8h47nb3k3lpzzafjf22y33c5p4rw7fn2d";
+      inherit dependencies buildDependencies features;
+    };
+    coco_0_1_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "coco";
+      version = "0.1.1";
+      authors = [ "Stjepan Glavina <stjepang@gmail.com>" ];
+      sha256 = "0hvj4jaj9y6i38c4dkii8nqq98cgx3kyx78cjqkdvk0aqq5sfr94";
       inherit dependencies buildDependencies features;
     };
     color_quant_1_0_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -81,21 +88,6 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0jwr40lr115zm2bydk1wja12gcxrmgsx0n1z1pipq00sab71maaj";
       inherit dependencies buildDependencies features;
     };
-    dbus_0_5_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "dbus";
-      version = "0.5.2";
-      authors = [ "David Henningsson <diwic@ubuntu.com>" ];
-      sha256 = "1ga3p2myqxbz34n2bbw4gk1ipf76mjr8r2rvrvnalwggymzfkhj7";
-      build = "build.rs";
-      inherit dependencies buildDependencies features;
-    };
-    deque_0_3_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "deque";
-      version = "0.3.1";
-      authors = [ "Alex Crichton <alex@alexcrichton.com>" "Samuel Fredrickson <kinghajj@gmail.com>" "Linus Färnstrand <faern@faern.net>" "Amanieu d'Antras <amanieu@gmail.com>" ];
-      sha256 = "04x8i5aagxmslk350i8qszyw7kmvrqc3d99g4qi1xnfmr61y7m68";
-      inherit dependencies buildDependencies features;
-    };
     dlib_0_3_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "dlib";
       version = "0.3.1";
@@ -103,11 +95,18 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "11mhh6g9vszp2ay3r46x4capnnmvvhx5hcp74bapxjhiixqjfvkr";
       inherit dependencies buildDependencies features;
     };
-    dtoa_0_4_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    dtoa_0_4_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "dtoa";
-      version = "0.4.1";
+      version = "0.4.2";
       authors = [ "David Tolnay <dtolnay@gmail.com>" ];
-      sha256 = "0mgg4r90yby68qg7y8csbclhsm53ac26vsyq615viq535plllhzw";
+      sha256 = "1bxsh6fags7nr36vlz07ik2a1rzyipc8x1y30kjk832hf2pzadmw";
+      inherit dependencies buildDependencies features;
+    };
+    either_1_2_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "either";
+      version = "1.2.0";
+      authors = [ "bluss" ];
+      sha256 = "0l72xaf1kwzgbl3andf3d2ggz7km9059rbmp90iywww8inlnqppp";
       inherit dependencies buildDependencies features;
     };
     enum_primitive_0_1_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -117,32 +116,39 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1a225rlsz7sz3nn14dar71kp2f9v08s3rwl6j55xp51mv01f695y";
       inherit dependencies buildDependencies features;
     };
-    error_chain_0_7_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "error-chain";
-      version = "0.7.2";
-      authors = [ "Brian Anderson <banderson@mozilla.com>" "Paul Colomiets <paul@colomiets.name>" "Colin Kiegel <kiegel@gmx.de>" "Yamakaky <yamakaky@yamaworld.fr>" ];
-      sha256 = "0b1r4ggdgy1djfvz2s4l5kirmfsmxd286y6wx0p9ahv2phb7inyi";
-      inherit dependencies buildDependencies features;
-    };
-    flate2_0_2_19_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    flate2_0_2_20_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "flate2";
-      version = "0.2.19";
+      version = "0.2.20";
       authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
-      sha256 = "1dpnvw4hcxplalr3bk527d9rfiy7c08580hji9dnfcv5fmdg1znq";
+      sha256 = "1am0d2vmqym1vcg7rvv516vpcrbhdn1jisy0q03r3nbzdzh54ppl";
+      inherit dependencies buildDependencies features;
+    };
+    fuchsia_zircon_0_2_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "fuchsia-zircon";
+      version = "0.2.1";
+      authors = [ "Raph Levien <raph@google.com>" ];
+      sha256 = "0yd4rd7ql1vdr349p6vgq2dnwmpylky1kjp8g1zgvp250jxrhddb";
+      inherit dependencies buildDependencies features;
+    };
+    fuchsia_zircon_sys_0_2_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "fuchsia-zircon-sys";
+      version = "0.2.0";
+      authors = [ "Raph Levien <raph@google.com>" ];
+      sha256 = "1yrqsrjwlhl3di6prxf5xmyd82gyjaysldbka5wwk83z11mpqh4w";
       inherit dependencies buildDependencies features;
     };
-    gcc_0_3_45_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "gcc";
-      version = "0.3.45";
+    futures_0_1_16_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "futures";
+      version = "0.1.16";
       authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
-      sha256 = "0d3pzpbh7wr7645i2rkg5f7c4bhp01a9syrw600fjcvqhkiykp5n";
+      sha256 = "0ndk8cl6l600a95q8il2c3y38jz50nhfsczps0nziadqdd45gy2b";
       inherit dependencies buildDependencies features;
     };
-    gif_0_9_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    gif_0_9_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "gif";
-      version = "0.9.1";
+      version = "0.9.2";
       authors = [ "nwin <nwin@users.noreply.github.com>" ];
-      sha256 = "16s7b0rqc6gg1fcbppakm3jy2q462w3qvykcmcmifmg7q7lwsg6r";
+      sha256 = "0dl76jrn6127w3bdg2b58p5psf8fpnbzdxdkw1i35ac8dn4vxcqa";
       inherit dependencies buildDependencies features;
     };
     glob_0_2_11_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -167,18 +173,18 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "112kh9hjcjjxdybl032mdhpwnr3qxw8j0ch6hwanwpcf3gz42g1h";
       inherit dependencies buildDependencies features;
     };
-    itoa_0_3_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    itoa_0_3_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "itoa";
-      version = "0.3.1";
+      version = "0.3.4";
       authors = [ "David Tolnay <dtolnay@gmail.com>" ];
-      sha256 = "0jp1wvfw0qqbyz0whbycp7xr5nx1ds5plh4wsfyj503xmjf9ab4k";
+      sha256 = "1nfkzz6vrgj0d9l3yzjkkkqzdgs68y294fjdbl7jq118qi8xc9d9";
       inherit dependencies buildDependencies features;
     };
-    jpeg_decoder_0_1_12_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    jpeg_decoder_0_1_13_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "jpeg-decoder";
-      version = "0.1.12";
+      version = "0.1.13";
       authors = [ "Ulf Nilsson <kaksmet@gmail.com>" ];
-      sha256 = "1f8y6v3alf93gwfmcd53izh77w2a1gv85zlhdbnyla2kna7r9pwz";
+      sha256 = "0w16gbywlm9p0p3wx34b85q4d1izrx89afcsxlc6g11cx2js4fa2";
       inherit dependencies buildDependencies features;
     };
     kernel32_sys_0_2_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -190,25 +196,18 @@ let kernel = buildPlatform.parsed.kernel.name;
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    lazy_static_0_1_16_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "lazy_static";
-      version = "0.1.16";
-      authors = [ "Marvin Löbel <loebel.marvin@gmail.com>" ];
-      sha256 = "0lc5ixs5bmnc43lfri2ynh9393l7vs0z3sw2v5rkaady2ivnznpc";
-      inherit dependencies buildDependencies features;
-    };
-    lazy_static_0_2_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    lazy_static_0_2_9_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "lazy_static";
-      version = "0.2.8";
+      version = "0.2.9";
       authors = [ "Marvin Löbel <loebel.marvin@gmail.com>" ];
-      sha256 = "1xbpxx7cd5kl60g87g43q80jxyrsildhxfjc42jb1x4jncknpwbl";
+      sha256 = "08ldzr5292y3hvi6l6v8l4i6v95lm1aysmnfln65h10sqrfh6iw7";
       inherit dependencies buildDependencies features;
     };
-    libc_0_2_21_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    libc_0_2_32_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "libc";
-      version = "0.2.21";
+      version = "0.2.32";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "0glj3lxwc8358cfw9pb5dd4zr9iynzj6w2ly59nshrggsw021j75";
+      sha256 = "1i8njlar6v9qvmkyfvwzhxrvkqw6ijp8fqdnya5csqixxz18a532";
       inherit dependencies buildDependencies features;
     };
     libloading_0_3_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -226,63 +225,56 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1cfsy2w26kbz9bjaqp9dh1wyyh47rpmhwvj4jpc1rmffbf438fvb";
       inherit dependencies buildDependencies features;
     };
-    metadeps_1_1_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "metadeps";
-      version = "1.1.1";
-      authors = [ "Josh Triplett <josh@joshtriplett.org>" ];
-      sha256 = "1px8v94jn4ps63gqmvgsfcqxrwjhpa9z4xr0y1lh95wn2063fsar";
-      inherit dependencies buildDependencies features;
-    };
-    miniz_sys_0_1_9_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    miniz_sys_0_1_10_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "miniz-sys";
-      version = "0.1.9";
+      version = "0.1.10";
       authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
-      sha256 = "09m2953zr0msq8cgk86991y4aqfvw3cxf52fx0d49jqy92nqmfmv";
+      sha256 = "11vg6phafxil87nbxgrlhcx5hjr3145wsbwwkfmibvnmzxfdmvln";
       libPath = "lib.rs";
       libName = "miniz_sys";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    num_bigint_0_1_37_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    num_bigint_0_1_40_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "num-bigint";
-      version = "0.1.37";
+      version = "0.1.40";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "0scyqfi5azf48yyc8fhns8i1g8zq1rax155hhj9mhr0c1j6w99gs";
+      sha256 = "0pkxd9mb4chdbipprxjc8ll7kjh79n278s2z663zmd80yg5xi788";
       inherit dependencies buildDependencies features;
     };
-    num_integer_0_1_34_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    num_integer_0_1_35_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "num-integer";
-      version = "0.1.34";
+      version = "0.1.35";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "1i160ddy78sgih3xq9r6raqmg4s83abwbphv4cvyb1lnwsh0b318";
+      sha256 = "0xybj8isi9b6wc646d5rc043i8l8j6wy0vrl4pn995qms9fxbbcc";
       inherit dependencies buildDependencies features;
     };
-    num_iter_0_1_33_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    num_iter_0_1_34_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "num-iter";
-      version = "0.1.33";
+      version = "0.1.34";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "1xjzf2p2vaqwknkr4s8ka5hn6cpr5rsshnydbpkn2pvapfzdrqd3";
+      sha256 = "02cld7x9dzbqbs6sxxzq1i22z3awlcd6ljkgvhkfr9rsnaxphzl9";
       inherit dependencies buildDependencies features;
     };
-    num_rational_0_1_36_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    num_rational_0_1_39_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "num-rational";
-      version = "0.1.36";
+      version = "0.1.39";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "0jibhs8xiap2wlv1xjwdvhyj4yrxwfisqbnfm53vjm5ldlijp87p";
+      sha256 = "1qsacdfp97zgpajc2pgbrbga3yag1f0k7yz0gi78vd165gxdwk3m";
       inherit dependencies buildDependencies features;
     };
-    num_traits_0_1_37_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    num_traits_0_1_40_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "num-traits";
-      version = "0.1.37";
+      version = "0.1.40";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "0rwzfmdjq6iz6plva2gi7agvy1w9sjs7aqjh0p115w57xiix2224";
+      sha256 = "1fr8ghp4i97q3agki54i0hpmqxv3s65i2mqd1pinc7w7arc3fplw";
       inherit dependencies buildDependencies features;
     };
-    num_cpus_1_3_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    num_cpus_1_7_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "num_cpus";
-      version = "1.3.0";
-      authors = [ "Sean McArthur <sean.monstar@gmail.com>" ];
-      sha256 = "0i0zm6qh932k9b67qf7f1vsczkdim5kg9qv73m7y5hhw1i781rrb";
+      version = "1.7.0";
+      authors = [ "Sean McArthur <sean@seanmonstar.com>" ];
+      sha256 = "0231xmd65ma3pqfiw8pkv9dvm9x708z4xlrwp3i0sgiwv408dz3f";
       inherit dependencies buildDependencies features;
     };
     phf_0_7_21_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -315,13 +307,6 @@ let kernel = buildPlatform.parsed.kernel.name;
       libPath = "src/lib.rs";
       inherit dependencies buildDependencies features;
     };
-    pkg_config_0_3_9_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "pkg-config";
-      version = "0.3.9";
-      authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
-      sha256 = "06k8fxgrsrxj8mjpjcq1n7mn2p1shpxif4zg9y5h09c7vy20s146";
-      inherit dependencies buildDependencies features;
-    };
     png_0_5_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "png";
       version = "0.5.2";
@@ -329,61 +314,70 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1pgann3f1ysgf8y1acw86v4s3ji1xk85ri353biyvh4i1cpn1g3q";
       inherit dependencies buildDependencies features;
     };
-    rand_0_3_15_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    rand_0_3_17_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "rand";
-      version = "0.3.15";
+      version = "0.3.17";
       authors = [ "The Rust Project Developers" ];
-      sha256 = "1fs30rc1xic40s1n7l3y7pxzfifpy03mgrvhy5ggp5p7zjfv3rr8";
+      sha256 = "06ra3pr36dlyq3kp5lbia8xnw5g0zsys2d69frr7y6df5hhb1r8j";
       inherit dependencies buildDependencies features;
     };
-    rayon_0_7_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    rayon_0_8_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "rayon";
-      version = "0.7.0";
-      authors = [ "Niko Matsakis <niko@alum.mit.edu>" ];
-      sha256 = "102qkpni68wc9fz1hmba1z8d6pgnl86g5gdl9i3h3ilc6zjymxx7";
+      version = "0.8.2";
+      authors = [ "Niko Matsakis <niko@alum.mit.edu>" "Josh Stone <cuviper@gmail.com>" ];
+      sha256 = "0d0mddg1k75hb9138pn8lysy2095jijrinskqbpgfr73s0jx6dq8";
       inherit dependencies buildDependencies features;
     };
-    rayon_core_1_0_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    rayon_core_1_2_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "rayon-core";
-      version = "1.0.0";
-      authors = [ "Niko Matsakis <niko@alum.mit.edu>" ];
-      sha256 = "0gv3ysmx69r20n0ywjnqbgm802jjzgg0rly1iv1ssphgn5gg4hsh";
+      version = "1.2.1";
+      authors = [ "Niko Matsakis <niko@alum.mit.edu>" "Josh Stone <cuviper@gmail.com>" ];
+      sha256 = "12xv2r0dqrgvla24bl5mfvcw0599dlhrj0mx620nq95nyds753kk";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    rustc_serialize_0_3_23_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "rustc-serialize";
-      version = "0.3.23";
-      authors = [ "The Rust Project Developers" ];
-      sha256 = "0s8i928syzkj1xrsfqf04xlyi4zl37bfpzilf160gi2vhcikj0lw";
+    redox_syscall_0_1_31_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "redox_syscall";
+      version = "0.1.31";
+      authors = [ "Jeremy Soller <jackpot51@gmail.com>" ];
+      sha256 = "0kipd9qslzin4fgj4jrxv6yz5l3l71gnbd7fq1jhk2j7f2sq33j4";
+      libName = "syscall";
       inherit dependencies buildDependencies features;
     };
-    rustc_version_0_1_7_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "rustc_version";
-      version = "0.1.7";
-      authors = [ "Marvin Löbel <loebel.marvin@gmail.com>" ];
-      sha256 = "0plm9pbyvcwfibd0kbhzil9xmr1bvqi8fgwlfw0x4vali8s6s99p";
+    redox_termios_0_1_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "redox_termios";
+      version = "0.1.1";
+      authors = [ "Jeremy Soller <jackpot51@gmail.com>" ];
+      sha256 = "04s6yyzjca552hdaqlvqhp3vw0zqbc304md5czyd3axh56iry8wh";
+      libPath = "src/lib.rs";
+      inherit dependencies buildDependencies features;
+    };
+    rustc_serialize_0_3_24_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "rustc-serialize";
+      version = "0.3.24";
+      authors = [ "The Rust Project Developers" ];
+      sha256 = "0rfk6p66mqkd3g36l0ddlv2rvnp1mp3lrq5frq9zz5cbnz5pmmxn";
       inherit dependencies buildDependencies features;
     };
-    scoped_threadpool_0_1_7_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    scoped_threadpool_0_1_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "scoped_threadpool";
-      version = "0.1.7";
+      version = "0.1.8";
       authors = [ "Marvin Löbel <loebel.marvin@gmail.com>" ];
-      sha256 = "0dg58f18i6v071640062n0vymr4h42cnj0xy8a7b80sc0mddykyk";
+      sha256 = "1al42hqbbijpah9bc6hw9c49nhnyrc0sj274ja1q3k9305c3s5a6";
       inherit dependencies buildDependencies features;
     };
-    semver_0_1_20_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "semver";
-      version = "0.1.20";
-      authors = [ "The Rust Project Developers" ];
-      sha256 = "05cdig0071hls2k8lxbqmyqpl0zjmc53i2d43mwzps033b8njh4n";
+    scopeguard_0_3_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "scopeguard";
+      version = "0.3.2";
+      authors = [ "bluss" ];
+      sha256 = "0xlvfawva4fnp6kwr5xjwf0q2d1w6di81nhfby1sa55xj1ia5zs2";
       inherit dependencies buildDependencies features;
     };
-    serde_0_9_13_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    serde_0_9_15_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "serde";
-      version = "0.9.13";
+      version = "0.9.15";
       authors = [ "Erick Tryzelaar <erick.tryzelaar@gmail.com>" ];
-      sha256 = "1lgh3mhmdagzb6wrm6nd4f9mfqwmw464hc8q99ia2qv4xwkx72xp";
+      sha256 = "0rlflkc57kvy69hnhj4arfsj7ic4hpihxsb00zg5lkdxfj5qjx9b";
       inherit dependencies buildDependencies features;
     };
     serde_json_0_9_10_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -407,20 +401,19 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1lz85l6y68hr62lv4baww29yy7g8pg20dlr0lbaswxmmcb0wl7gd";
       inherit dependencies buildDependencies features;
     };
-    target_build_utils_0_3_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    target_build_utils_0_3_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "target_build_utils";
-      version = "0.3.0";
+      version = "0.3.1";
       authors = [ "Simonas Kazlauskas <target_build_utils@kazlauskas.me>" ];
-      sha256 = "03vxpzmcsvzi1zzjj1h9c956m9s815v3ikrxa1mz1h5hzs3q7bkg";
+      sha256 = "1b450nyxlbgicp2p45mhxiv6yv0z7s4iw01lsaqh3v7b4bm53flj";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    tempfile_2_1_5_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    tempfile_2_2_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "tempfile";
-      version = "2.1.5";
+      version = "2.2.0";
       authors = [ "Steven Allen <steven@stebalien.com>" ];
-      sha256 = "1yz8aaj78z9gsn4b71y0m6fa5bnxhqafcczhxvmwra56k943aqkw";
-      build = "build.rs";
+      sha256 = "1z3l901ipvi0s0mdppw4lwfa77ydb22rfnf6y9sh0pifj7ah5drf";
       inherit dependencies buildDependencies features;
     };
     term_size_0_3_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -430,18 +423,18 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "054d5avad49sy5nfaaaphai4kv4rmdh6q0npchnvdhpxp02lcfhs";
       inherit dependencies buildDependencies features;
     };
-    toml_0_2_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "toml";
-      version = "0.2.1";
-      authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
-      sha256 = "0p4rkaqhmk4fp6iqpxfgp3p98hxhbs2wmla3fq531n875h922yqs";
+    termion_1_5_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "termion";
+      version = "1.5.1";
+      authors = [ "ticki <Ticki@users.noreply.github.com>" "gycos <alexandre.bury@gmail.com>" "IGI-111 <igi-111@protonmail.com>" ];
+      sha256 = "02gq4vd8iws1f3gjrgrgpajsk2bk43nds5acbbb4s8dvrdvr8nf1";
       inherit dependencies buildDependencies features;
     };
-    unicode_segmentation_1_1_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "unicode-segmentation";
-      version = "1.1.0";
-      authors = [ "kwantam <kwantam@gmail.com>" ];
-      sha256 = "10hk7wy0217jwdbp27p36skwkig5lbhk482yfzij9m87h247rry0";
+    textwrap_0_8_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "textwrap";
+      version = "0.8.0";
+      authors = [ "Martin Geisler <martin@geisler.net>" ];
+      sha256 = "02j8apii1032cvp9fwrxw4pf11xb287j2n1iv1iixp8yh6vzrq41";
       inherit dependencies buildDependencies features;
     };
     unicode_width_0_1_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -451,40 +444,48 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1rp7a04icn9y5c0lm74nrd4py0rdl0af8bhdwq7g478n1xifpifl";
       inherit dependencies buildDependencies features;
     };
-    vec_map_0_7_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    vec_map_0_8_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "vec_map";
-      version = "0.7.0";
+      version = "0.8.0";
       authors = [ "Alex Crichton <alex@alexcrichton.com>" "Jorge Aparicio <japaricious@gmail.com>" "Alexis Beingessner <a.beingessner@gmail.com>" "Brian Anderson <>" "tbu- <>" "Manish Goregaokar <>" "Aaron Turon <aturon@mozilla.com>" "Adolfo Ochagavía <>" "Niko Matsakis <>" "Steven Fackler <>" "Chase Southwood <csouth3@illinois.edu>" "Eduard Burtescu <>" "Florian Wilkens <>" "Félix Raimundo <>" "Tibor Benke <>" "Markus Siemens <markus@m-siemens.de>" "Josh Branchaud <jbranchaud@gmail.com>" "Huon Wilson <dbau.pp@gmail.com>" "Corey Farwell <coref@rwell.org>" "Aaron Liblong <>" "Nick Cameron <nrc@ncameron.org>" "Patrick Walton <pcwalton@mimiga.net>" "Felix S Klock II <>" "Andrew Paseltiner <apaseltiner@gmail.com>" "Sean McArthur <sean.monstar@gmail.com>" "Vadim Petrochenkov <>" ];
-      sha256 = "0jawvi83b1nm101nam0w71kdyh7cy3fr0l9qj1hfcjvzvihfk2l1";
+      sha256 = "07sgxp3cf1a4cxm9n3r27fcvqmld32bl2576mrcahnvm34j11xay";
       inherit dependencies buildDependencies features;
     };
-    way_cooler_bg_0_2_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "way-cooler-bg";
-      version = "0.2.1";
+    way_cooler_client_helpers_0_1_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "way-cooler-client-helpers";
+      version = "0.1.0";
       authors = [ "Timidger <APragmaticPlace@gmail.com>" ];
-      sha256 = "04sa2g4kisc6g15fam7ciqya96l5ajfd8x2fq5i46m22qrvagvq2";
+      sha256 = "0749lh5crd0rhq4dxij9mb3y5902laazjd01l6ci5782bjfk4s39";
       inherit dependencies buildDependencies features;
     };
-    wayland_client_0_6_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    wayland_client_0_9_10_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "wayland-client";
-      version = "0.6.2";
+      version = "0.9.10";
       authors = [ "Victor Berger <victor.berger@m4x.org>" ];
-      sha256 = "04p9wjjvd4ahylhb27i7aggcrchcqk9ykpny6hjsc1lqfbqbhj3d";
+      sha256 = "1cs7zwvqahiysnfqfask96zpfr2bp47dlwwwd9ap8ccvcjbspj67";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    wayland_scanner_0_6_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    wayland_scanner_0_9_10_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "wayland-scanner";
-      version = "0.6.0";
+      version = "0.9.10";
       authors = [ "Victor Berger <victor.berger@m4x.org>" ];
-      sha256 = "01x9i8ngl9m3hngv7p0xb2qfwfxpcljhbrils506cf1l1q8838kb";
+      sha256 = "0vhnj3vfnrknvdmy72pjh7dck5q5sz1v8kfr0qqzkqf0ylavvyb2";
       inherit dependencies buildDependencies features;
     };
-    wayland_sys_0_6_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    wayland_sys_0_9_10_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "wayland-sys";
-      version = "0.6.0";
+      version = "0.9.10";
       authors = [ "Victor Berger <victor.berger@m4x.org>" ];
-      sha256 = "0m6db0kld2d4xv4ai9kxlqrh362hwi0030b4zbss0sfha1hx5mfl";
+      sha256 = "011q7lfii222whvif39asvryl1sf3rc1fxp8qs8gh84kr4mna0k8";
+      inherit dependencies buildDependencies features;
+    };
+    wc_bg_0_3_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "wc-bg";
+      version = "0.3.0";
+      authors = [ "Timidger <APragmaticPlace@gmail.com>" ];
+      sha256 = "1jywymr80k96481vr6nyyqhlf2gj2n2zgvkwkny2m84v9n3pqn62";
+      build = "build.rs";
       inherit dependencies buildDependencies features;
     };
     winapi_0_2_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -502,11 +503,11 @@ let kernel = buildPlatform.parsed.kernel.name;
       libName = "build";
       inherit dependencies buildDependencies features;
     };
-    xml_rs_0_3_6_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    xml_rs_0_6_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "xml-rs";
-      version = "0.3.6";
+      version = "0.6.1";
       authors = [ "Vladimir Matveev <vladimir.matweev@gmail.com>" ];
-      sha256 = "1g1cclib7fj900m4669vxlz45lxcq0m36g7cd8chl494c2xsgj15";
+      sha256 = "0adjwgmn061p60n81s52a9p26y2jdc20wvinsyw2nzmby5wvnbwk";
       libPath = "src/lib.rs";
       libName = "xml";
       crateBin = [ {  name = "xml-analyze";  path = "src/analyze.rs"; } ];
@@ -516,116 +517,124 @@ let kernel = buildPlatform.parsed.kernel.name;
 in
 rec {
   ansi_term_0_9_0 = ansi_term_0_9_0_ rec {};
-  atty_0_2_2 = atty_0_2_2_ rec {
-    dependencies = (if !(kernel == "windows") then [ libc_0_2_21 ] else [])
+  atty_0_2_3 = atty_0_2_3_ rec {
+    dependencies = (if kernel == "redox" then [ termion_1_5_1 ] else [])
+      ++ (if (kernel == "linux" || kernel == "darwin") then [ libc_0_2_32 ] else [])
       ++ (if kernel == "windows" then [ kernel32_sys_0_2_2 winapi_0_2_8 ] else []);
   };
-  libc_0_2_21_features."default".from_atty_0_2_2__default = true;
-  kernel32_sys_0_2_2_features."default".from_atty_0_2_2__default = true;
-  winapi_0_2_8_features."default".from_atty_0_2_2__default = true;
-  bitflags_0_6_0 = bitflags_0_6_0_ rec {};
+  termion_1_5_1_features."default".from_atty_0_2_3__default = true;
+  libc_0_2_32_features."default".from_atty_0_2_3__default = false;
+  kernel32_sys_0_2_2_features."default".from_atty_0_2_3__default = true;
+  winapi_0_2_8_features."default".from_atty_0_2_3__default = true;
   bitflags_0_7_0 = bitflags_0_7_0_ rec {};
-  bitflags_0_8_2 = bitflags_0_8_2_ rec {
-    features = mkFeatures bitflags_0_8_2_features;
+  bitflags_0_9_1 = bitflags_0_9_1_ rec {
+    features = mkFeatures bitflags_0_9_1_features;
   };
-  bitflags_0_8_2_features."i128".self_unstable = hasFeature (bitflags_0_8_2_features."unstable" or {});
+  bitflags_0_9_1_features."example_generated".self_default = hasDefault bitflags_0_9_1_features;
   byteorder_0_5_3 = byteorder_0_5_3_ rec {
     features = mkFeatures byteorder_0_5_3_features;
   };
   byteorder_0_5_3_features."std".self_default = hasDefault byteorder_0_5_3_features;
-  byteorder_1_0_0 = byteorder_1_0_0_ rec {
-    features = mkFeatures byteorder_1_0_0_features;
-  };
-  byteorder_1_0_0_features."std".self_default = hasDefault byteorder_1_0_0_features;
-  clap_2_23_2 = clap_2_23_2_ rec {
-    dependencies = [ ansi_term_0_9_0 atty_0_2_2 bitflags_0_8_2 strsim_0_6_0 term_size_0_3_0 unicode_segmentation_1_1_0 unicode_width_0_1_4 vec_map_0_7_0 ]
-      ++ (if lib.lists.any (x: x == "ansi_term") features then [ansi_term_0_9_0] else [])      ++ (if lib.lists.any (x: x == "atty") features then [atty_0_2_2] else [])      ++ (if lib.lists.any (x: x == "strsim") features then [strsim_0_6_0] else [])      ++ (if lib.lists.any (x: x == "term_size") features then [term_size_0_3_0] else []);
-    features = mkFeatures clap_2_23_2_features;
-  };
-  clap_2_23_2_features."".self = true;
-  clap_2_23_2_features."ansi_term".self_color = hasFeature (clap_2_23_2_features."color" or {});
-  clap_2_23_2_features."atty".self_color = hasFeature (clap_2_23_2_features."color" or {});
-  clap_2_23_2_features."suggestions".self_default = hasDefault clap_2_23_2_features;
-  clap_2_23_2_features."color".self_default = hasDefault clap_2_23_2_features;
-  clap_2_23_2_features."wrap_help".self_default = hasDefault clap_2_23_2_features;
-  clap_2_23_2_features."clippy".self_lints = hasFeature (clap_2_23_2_features."lints" or {});
-  clap_2_23_2_features."strsim".self_suggestions = hasFeature (clap_2_23_2_features."suggestions" or {});
-  clap_2_23_2_features."term_size".self_wrap_help = hasFeature (clap_2_23_2_features."wrap_help" or {});
-  clap_2_23_2_features."yaml-rust".self_yaml = hasFeature (clap_2_23_2_features."yaml" or {});
-  ansi_term_0_9_0_features."default".from_clap_2_23_2__default = true;
-  atty_0_2_2_features."default".from_clap_2_23_2__default = true;
-  bitflags_0_8_2_features."default".from_clap_2_23_2__default = true;
-  clippy_0_0_0_features."default".from_clap_2_23_2__default = true;
-  strsim_0_6_0_features."default".from_clap_2_23_2__default = true;
-  term_size_0_3_0_features."default".from_clap_2_23_2__default = true;
-  unicode_segmentation_1_1_0_features."default".from_clap_2_23_2__default = true;
-  unicode_width_0_1_4_features."default".from_clap_2_23_2__default = true;
-  vec_map_0_7_0_features."default".from_clap_2_23_2__default = true;
-  yaml_rust_0_0_0_features."default".from_clap_2_23_2__default = true;
-  color_quant_1_0_0 = color_quant_1_0_0_ rec {};
-  dbus_0_5_2 = dbus_0_5_2_ rec {
-    dependencies = [ libc_0_2_21 ];
-    buildDependencies = [ metadeps_1_1_1 ];
-    features = mkFeatures dbus_0_5_2_features;
-  };
-  dbus_0_5_2_features."".self = true;
-  libc_0_2_21_features."default".from_dbus_0_5_2__default = true;
-  deque_0_3_1 = deque_0_3_1_ rec {
-    dependencies = [ rand_0_3_15 ];
+  byteorder_1_1_0 = byteorder_1_1_0_ rec {
+    features = mkFeatures byteorder_1_1_0_features;
   };
-  rand_0_3_15_features."default".from_deque_0_3_1__default = true;
+  byteorder_1_1_0_features."std".self_default = hasDefault byteorder_1_1_0_features;
+  cc_1_0_0 = cc_1_0_0_ rec {
+    dependencies = [];
+    features = mkFeatures cc_1_0_0_features;
+  };
+  cc_1_0_0_features."rayon".self_parallel = hasFeature (cc_1_0_0_features."parallel" or {});
+  rayon_0_0_0_features."default".from_cc_1_0_0__default = true;
+  clap_2_26_2 = clap_2_26_2_ rec {
+    dependencies = [ ansi_term_0_9_0 atty_0_2_3 bitflags_0_9_1 strsim_0_6_0 term_size_0_3_0 textwrap_0_8_0 unicode_width_0_1_4 vec_map_0_8_0 ]
+      ++ (if lib.lists.any (x: x == "ansi_term") features then [ansi_term_0_9_0] else [])      ++ (if lib.lists.any (x: x == "atty") features then [atty_0_2_3] else [])      ++ (if lib.lists.any (x: x == "strsim") features then [strsim_0_6_0] else [])      ++ (if lib.lists.any (x: x == "term_size") features then [term_size_0_3_0] else []);
+    features = mkFeatures clap_2_26_2_features;
+  };
+  clap_2_26_2_features."".self = true;
+  clap_2_26_2_features."ansi_term".self_color = hasFeature (clap_2_26_2_features."color" or {});
+  clap_2_26_2_features."atty".self_color = hasFeature (clap_2_26_2_features."color" or {});
+  clap_2_26_2_features."suggestions".self_default = hasDefault clap_2_26_2_features;
+  clap_2_26_2_features."color".self_default = hasDefault clap_2_26_2_features;
+  clap_2_26_2_features."wrap_help".self_default = hasDefault clap_2_26_2_features;
+  clap_2_26_2_features."yaml".self_doc = hasFeature (clap_2_26_2_features."doc" or {});
+  clap_2_26_2_features."clippy".self_lints = hasFeature (clap_2_26_2_features."lints" or {});
+  clap_2_26_2_features."strsim".self_suggestions = hasFeature (clap_2_26_2_features."suggestions" or {});
+  clap_2_26_2_features."term_size".self_wrap_help = hasFeature (clap_2_26_2_features."wrap_help" or {});
+  clap_2_26_2_features."yaml-rust".self_yaml = hasFeature (clap_2_26_2_features."yaml" or {});
+  ansi_term_0_9_0_features."default".from_clap_2_26_2__default = true;
+  atty_0_2_3_features."default".from_clap_2_26_2__default = true;
+  bitflags_0_9_1_features."default".from_clap_2_26_2__default = true;
+  clippy_0_0_0_features."default".from_clap_2_26_2__default = true;
+  strsim_0_6_0_features."default".from_clap_2_26_2__default = true;
+  term_size_0_3_0_features."default".from_clap_2_26_2__default = true;
+  textwrap_0_8_0_features."default".from_clap_2_26_2__default = true;
+  unicode_width_0_1_4_features."default".from_clap_2_26_2__default = true;
+  vec_map_0_8_0_features."default".from_clap_2_26_2__default = true;
+  yaml_rust_0_0_0_features."default".from_clap_2_26_2__default = true;
+  coco_0_1_1 = coco_0_1_1_ rec {
+    dependencies = [ either_1_2_0 scopeguard_0_3_2 ];
+    features = mkFeatures coco_0_1_1_features;
+  };
+  coco_0_1_1_features."".self = true;
+  either_1_2_0_features."default".from_coco_0_1_1__default = true;
+  scopeguard_0_3_2_features."default".from_coco_0_1_1__default = true;
+  color_quant_1_0_0 = color_quant_1_0_0_ rec {};
   dlib_0_3_1 = dlib_0_3_1_ rec {
     dependencies = [ libloading_0_3_4 ];
     features = mkFeatures dlib_0_3_1_features;
   };
   dlib_0_3_1_features."".self = true;
   libloading_0_3_4_features."default".from_dlib_0_3_1__default = true;
-  dtoa_0_4_1 = dtoa_0_4_1_ rec {};
+  dtoa_0_4_2 = dtoa_0_4_2_ rec {};
+  either_1_2_0 = either_1_2_0_ rec {
+    features = mkFeatures either_1_2_0_features;
+  };
+  either_1_2_0_features."use_std".self_default = hasDefault either_1_2_0_features;
   enum_primitive_0_1_1 = enum_primitive_0_1_1_ rec {
-    dependencies = [ num_traits_0_1_37 ];
+    dependencies = [ num_traits_0_1_40 ];
+  };
+  num_traits_0_1_40_features."default".from_enum_primitive_0_1_1__default = false;
+  flate2_0_2_20 = flate2_0_2_20_ rec {
+    dependencies = [ libc_0_2_32 miniz_sys_0_1_10 ]
+      ++ (if lib.lists.any (x: x == "miniz-sys") features then [miniz_sys_0_1_10] else []);
+    features = mkFeatures flate2_0_2_20_features;
+  };
+  flate2_0_2_20_features."".self = true;
+  flate2_0_2_20_features."miniz-sys".self_default = hasDefault flate2_0_2_20_features;
+  flate2_0_2_20_features."tokio-io".self_tokio = hasFeature (flate2_0_2_20_features."tokio" or {});
+  flate2_0_2_20_features."futures".self_tokio = hasFeature (flate2_0_2_20_features."tokio" or {});
+  flate2_0_2_20_features."libz-sys".self_zlib = hasFeature (flate2_0_2_20_features."zlib" or {});
+  futures_0_0_0_features."default".from_flate2_0_2_20__default = true;
+  libc_0_2_32_features."default".from_flate2_0_2_20__default = true;
+  libz_sys_0_0_0_features."default".from_flate2_0_2_20__default = true;
+  miniz_sys_0_1_10_features."default".from_flate2_0_2_20__default = true;
+  tokio_io_0_0_0_features."default".from_flate2_0_2_20__default = true;
+  fuchsia_zircon_0_2_1 = fuchsia_zircon_0_2_1_ rec {
+    dependencies = [ fuchsia_zircon_sys_0_2_0 ];
+  };
+  fuchsia_zircon_sys_0_2_0_features."default".from_fuchsia_zircon_0_2_1__default = true;
+  fuchsia_zircon_sys_0_2_0 = fuchsia_zircon_sys_0_2_0_ rec {
+    dependencies = [ bitflags_0_7_0 ];
   };
-  num_traits_0_1_37_features."default".from_enum_primitive_0_1_1__default = false;
-  error_chain_0_7_2 = error_chain_0_7_2_ rec {
-    dependencies = [];
-    features = mkFeatures error_chain_0_7_2_features;
-  };
-  error_chain_0_7_2_features."backtrace".self_default = hasDefault error_chain_0_7_2_features;
-  error_chain_0_7_2_features."example_generated".self_default = hasDefault error_chain_0_7_2_features;
-  backtrace_0_0_0_features."default".from_error_chain_0_7_2__default = true;
-  flate2_0_2_19 = flate2_0_2_19_ rec {
-    dependencies = [ libc_0_2_21 miniz_sys_0_1_9 ]
-      ++ (if lib.lists.any (x: x == "miniz-sys") features then [miniz_sys_0_1_9] else []);
-    features = mkFeatures flate2_0_2_19_features;
-  };
-  flate2_0_2_19_features."".self = true;
-  flate2_0_2_19_features."miniz-sys".self_default = hasDefault flate2_0_2_19_features;
-  flate2_0_2_19_features."tokio-io".self_tokio = hasFeature (flate2_0_2_19_features."tokio" or {});
-  flate2_0_2_19_features."futures".self_tokio = hasFeature (flate2_0_2_19_features."tokio" or {});
-  flate2_0_2_19_features."libz-sys".self_zlib = hasFeature (flate2_0_2_19_features."zlib" or {});
-  futures_0_0_0_features."default".from_flate2_0_2_19__default = true;
-  libc_0_2_21_features."default".from_flate2_0_2_19__default = true;
-  libz_sys_0_0_0_features."default".from_flate2_0_2_19__default = true;
-  miniz_sys_0_1_9_features."default".from_flate2_0_2_19__default = true;
-  tokio_io_0_0_0_features."default".from_flate2_0_2_19__default = true;
-  gcc_0_3_45 = gcc_0_3_45_ rec {
-    dependencies = [];
-    features = mkFeatures gcc_0_3_45_features;
+  bitflags_0_7_0_features."default".from_fuchsia_zircon_sys_0_2_0__default = true;
+  futures_0_1_16 = futures_0_1_16_ rec {
+    features = mkFeatures futures_0_1_16_features;
   };
-  gcc_0_3_45_features."rayon".self_parallel = hasFeature (gcc_0_3_45_features."parallel" or {});
-  rayon_0_0_0_features."default".from_gcc_0_3_45__default = true;
-  gif_0_9_1 = gif_0_9_1_ rec {
+  futures_0_1_16_features."use_std".self_default = hasDefault futures_0_1_16_features;
+  futures_0_1_16_features."with-deprecated".self_default = hasDefault futures_0_1_16_features;
+  gif_0_9_2 = gif_0_9_2_ rec {
     dependencies = [ color_quant_1_0_0 lzw_0_10_0 ];
-    features = mkFeatures gif_0_9_1_features;
+    features = mkFeatures gif_0_9_2_features;
   };
-  gif_0_9_1_features."libc".self_c_api = hasFeature (gif_0_9_1_features."c_api" or {});
-  gif_0_9_1_features."raii_no_panic".self_default = hasDefault gif_0_9_1_features;
-  color_quant_1_0_0_features."default".from_gif_0_9_1__default = true;
-  libc_0_0_0_features."default".from_gif_0_9_1__default = true;
-  lzw_0_10_0_features."default".from_gif_0_9_1__default = true;
+  gif_0_9_2_features."libc".self_c_api = hasFeature (gif_0_9_2_features."c_api" or {});
+  gif_0_9_2_features."raii_no_panic".self_default = hasDefault gif_0_9_2_features;
+  color_quant_1_0_0_features."default".from_gif_0_9_2__default = true;
+  libc_0_0_0_features."default".from_gif_0_9_2__default = true;
+  lzw_0_10_0_features."default".from_gif_0_9_2__default = true;
   glob_0_2_11 = glob_0_2_11_ rec {};
   image_0_10_4 = image_0_10_4_ rec {
-    dependencies = [ byteorder_0_5_3 enum_primitive_0_1_1 gif_0_9_1 glob_0_2_11 jpeg_decoder_0_1_12 num_iter_0_1_33 num_rational_0_1_36 num_traits_0_1_37 png_0_5_2 scoped_threadpool_0_1_7 ]
-      ++ (if lib.lists.any (x: x == "gif") features then [gif_0_9_1] else [])      ++ (if lib.lists.any (x: x == "jpeg-decoder") features then [jpeg_decoder_0_1_12] else [])      ++ (if lib.lists.any (x: x == "png") features then [png_0_5_2] else [])      ++ (if lib.lists.any (x: x == "scoped_threadpool") features then [scoped_threadpool_0_1_7] else []);
+    dependencies = [ byteorder_0_5_3 enum_primitive_0_1_1 gif_0_9_2 glob_0_2_11 jpeg_decoder_0_1_13 num_iter_0_1_34 num_rational_0_1_39 num_traits_0_1_40 png_0_5_2 scoped_threadpool_0_1_8 ]
+      ++ (if lib.lists.any (x: x == "gif") features then [gif_0_9_2] else [])      ++ (if lib.lists.any (x: x == "jpeg-decoder") features then [jpeg_decoder_0_1_13] else [])      ++ (if lib.lists.any (x: x == "png") features then [png_0_5_2] else [])      ++ (if lib.lists.any (x: x == "scoped_threadpool") features then [scoped_threadpool_0_1_8] else []);
     features = mkFeatures image_0_10_4_features;
   };
   image_0_10_4_features."".self = true;
@@ -647,112 +656,105 @@ rec {
   image_0_10_4_features."png".self_png_codec = hasFeature (image_0_10_4_features."png_codec" or {});
   byteorder_0_5_3_features."default".from_image_0_10_4__default = true;
   enum_primitive_0_1_1_features."default".from_image_0_10_4__default = true;
-  gif_0_9_1_features."default".from_image_0_10_4__default = true;
+  gif_0_9_2_features."default".from_image_0_10_4__default = true;
   glob_0_2_11_features."default".from_image_0_10_4__default = true;
-  jpeg_decoder_0_1_12_features."default".from_image_0_10_4__default = true;
-  num_iter_0_1_33_features."default".from_image_0_10_4__default = true;
-  num_rational_0_1_36_features."default".from_image_0_10_4__default = true;
-  num_traits_0_1_37_features."default".from_image_0_10_4__default = true;
+  jpeg_decoder_0_1_13_features."default".from_image_0_10_4__default = true;
+  num_iter_0_1_34_features."default".from_image_0_10_4__default = true;
+  num_rational_0_1_39_features."default".from_image_0_10_4__default = true;
+  num_traits_0_1_40_features."default".from_image_0_10_4__default = true;
   png_0_5_2_features."default".from_image_0_10_4__default = true;
-  scoped_threadpool_0_1_7_features."default".from_image_0_10_4__default = true;
+  scoped_threadpool_0_1_8_features."default".from_image_0_10_4__default = true;
   inflate_0_1_1 = inflate_0_1_1_ rec {
     features = mkFeatures inflate_0_1_1_features;
   };
   inflate_0_1_1_features."".self = true;
-  itoa_0_3_1 = itoa_0_3_1_ rec {};
-  jpeg_decoder_0_1_12 = jpeg_decoder_0_1_12_ rec {
-    dependencies = [ byteorder_1_0_0 rayon_0_7_0 ]
-      ++ (if lib.lists.any (x: x == "rayon") features then [rayon_0_7_0] else []);
-    features = mkFeatures jpeg_decoder_0_1_12_features;
-  };
-  jpeg_decoder_0_1_12_features."".self = true;
-  jpeg_decoder_0_1_12_features."rayon".self_default = hasDefault jpeg_decoder_0_1_12_features;
-  byteorder_1_0_0_features."default".from_jpeg_decoder_0_1_12__default = true;
-  rayon_0_7_0_features."default".from_jpeg_decoder_0_1_12__default = true;
+  itoa_0_3_4 = itoa_0_3_4_ rec {
+    features = mkFeatures itoa_0_3_4_features;
+  };
+  itoa_0_3_4_features."".self = true;
+  jpeg_decoder_0_1_13 = jpeg_decoder_0_1_13_ rec {
+    dependencies = [ byteorder_1_1_0 rayon_0_8_2 ]
+      ++ (if lib.lists.any (x: x == "rayon") features then [rayon_0_8_2] else []);
+    features = mkFeatures jpeg_decoder_0_1_13_features;
+  };
+  jpeg_decoder_0_1_13_features."".self = true;
+  jpeg_decoder_0_1_13_features."rayon".self_default = hasDefault jpeg_decoder_0_1_13_features;
+  byteorder_1_1_0_features."default".from_jpeg_decoder_0_1_13__default = true;
+  rayon_0_8_2_features."default".from_jpeg_decoder_0_1_13__default = true;
   kernel32_sys_0_2_2 = kernel32_sys_0_2_2_ rec {
     dependencies = [ winapi_0_2_8 ];
     buildDependencies = [ winapi_build_0_1_1 ];
   };
   winapi_0_2_8_features."default".from_kernel32_sys_0_2_2__default = true;
-  lazy_static_0_1_16 = lazy_static_0_1_16_ rec {
-    features = mkFeatures lazy_static_0_1_16_features;
-  };
-  lazy_static_0_1_16_features."".self = true;
-  lazy_static_0_2_8 = lazy_static_0_2_8_ rec {
+  lazy_static_0_2_9 = lazy_static_0_2_9_ rec {
     dependencies = [];
-    features = mkFeatures lazy_static_0_2_8_features;
+    features = mkFeatures lazy_static_0_2_9_features;
   };
-  lazy_static_0_2_8_features."nightly".self_spin_no_std = hasFeature (lazy_static_0_2_8_features."spin_no_std" or {});
-  lazy_static_0_2_8_features."spin".self_spin_no_std = hasFeature (lazy_static_0_2_8_features."spin_no_std" or {});
-  spin_0_0_0_features."default".from_lazy_static_0_2_8__default = true;
-  libc_0_2_21 = libc_0_2_21_ rec {
-    features = mkFeatures libc_0_2_21_features;
+  lazy_static_0_2_9_features."nightly".self_spin_no_std = hasFeature (lazy_static_0_2_9_features."spin_no_std" or {});
+  lazy_static_0_2_9_features."spin".self_spin_no_std = hasFeature (lazy_static_0_2_9_features."spin_no_std" or {});
+  spin_0_0_0_features."default".from_lazy_static_0_2_9__default = true;
+  libc_0_2_32 = libc_0_2_32_ rec {
+    features = mkFeatures libc_0_2_32_features;
   };
-  libc_0_2_21_features."use_std".self_default = hasDefault libc_0_2_21_features;
+  libc_0_2_32_features."use_std".self_default = hasDefault libc_0_2_32_features;
   libloading_0_3_4 = libloading_0_3_4_ rec {
-    dependencies = [ lazy_static_0_2_8 ]
+    dependencies = [ lazy_static_0_2_9 ]
       ++ (if kernel == "windows" then [ kernel32_sys_0_2_2 winapi_0_2_8 ] else []);
-    buildDependencies = [ target_build_utils_0_3_0 ];
+    buildDependencies = [ target_build_utils_0_3_1 ];
   };
-  lazy_static_0_2_8_features."default".from_libloading_0_3_4__default = true;
+  lazy_static_0_2_9_features."default".from_libloading_0_3_4__default = true;
   kernel32_sys_0_2_2_features."default".from_libloading_0_3_4__default = true;
   winapi_0_2_8_features."default".from_libloading_0_3_4__default = true;
   lzw_0_10_0 = lzw_0_10_0_ rec {
     features = mkFeatures lzw_0_10_0_features;
   };
   lzw_0_10_0_features."raii_no_panic".self_default = hasDefault lzw_0_10_0_features;
-  metadeps_1_1_1 = metadeps_1_1_1_ rec {
-    dependencies = [ error_chain_0_7_2 pkg_config_0_3_9 toml_0_2_1 ];
-  };
-  error_chain_0_7_2_features."default".from_metadeps_1_1_1__default = false;
-  pkg_config_0_3_9_features."default".from_metadeps_1_1_1__default = true;
-  toml_0_2_1_features."default".from_metadeps_1_1_1__default = false;
-  miniz_sys_0_1_9 = miniz_sys_0_1_9_ rec {
-    dependencies = [ libc_0_2_21 ];
-    buildDependencies = [ gcc_0_3_45 ];
-  };
-  libc_0_2_21_features."default".from_miniz_sys_0_1_9__default = true;
-  num_bigint_0_1_37 = num_bigint_0_1_37_ rec {
-    dependencies = [ num_integer_0_1_34 num_traits_0_1_37 rand_0_3_15 rustc_serialize_0_3_23 ]
-      ++ (if lib.lists.any (x: x == "rand") features then [rand_0_3_15] else [])      ++ (if lib.lists.any (x: x == "rustc-serialize") features then [rustc_serialize_0_3_23] else []);
-    features = mkFeatures num_bigint_0_1_37_features;
-  };
-  num_bigint_0_1_37_features."".self = true;
-  num_bigint_0_1_37_features."rand".self_default = hasDefault num_bigint_0_1_37_features;
-  num_bigint_0_1_37_features."rustc-serialize".self_default = hasDefault num_bigint_0_1_37_features;
-  num_integer_0_1_34_features."default".from_num_bigint_0_1_37__default = true;
-  num_traits_0_1_37_features."default".from_num_bigint_0_1_37__default = true;
-  rand_0_3_15_features."default".from_num_bigint_0_1_37__default = true;
-  rustc_serialize_0_3_23_features."default".from_num_bigint_0_1_37__default = true;
-  serde_0_0_0_features."default".from_num_bigint_0_1_37__default = true;
-  num_integer_0_1_34 = num_integer_0_1_34_ rec {
-    dependencies = [ num_traits_0_1_37 ];
-  };
-  num_traits_0_1_37_features."default".from_num_integer_0_1_34__default = true;
-  num_iter_0_1_33 = num_iter_0_1_33_ rec {
-    dependencies = [ num_integer_0_1_34 num_traits_0_1_37 ];
-  };
-  num_integer_0_1_34_features."default".from_num_iter_0_1_33__default = true;
-  num_traits_0_1_37_features."default".from_num_iter_0_1_33__default = true;
-  num_rational_0_1_36 = num_rational_0_1_36_ rec {
-    dependencies = [ num_bigint_0_1_37 num_integer_0_1_34 num_traits_0_1_37 rustc_serialize_0_3_23 ]
-      ++ (if lib.lists.any (x: x == "num-bigint") features then [num_bigint_0_1_37] else [])      ++ (if lib.lists.any (x: x == "rustc-serialize") features then [rustc_serialize_0_3_23] else []);
-    features = mkFeatures num_rational_0_1_36_features;
-  };
-  num_rational_0_1_36_features."".self = true;
-  num_rational_0_1_36_features."num-bigint".self_bigint = hasFeature (num_rational_0_1_36_features."bigint" or {});
-  num_rational_0_1_36_features."bigint".self_default = hasDefault num_rational_0_1_36_features;
-  num_rational_0_1_36_features."rustc-serialize".self_default = hasDefault num_rational_0_1_36_features;
-  num_bigint_0_1_37_features."default".from_num_rational_0_1_36__default = true;
-  num_integer_0_1_34_features."default".from_num_rational_0_1_36__default = true;
-  num_traits_0_1_37_features."default".from_num_rational_0_1_36__default = true;
-  rustc_serialize_0_3_23_features."default".from_num_rational_0_1_36__default = true;
-  serde_0_0_0_features."default".from_num_rational_0_1_36__default = true;
-  num_traits_0_1_37 = num_traits_0_1_37_ rec {};
-  num_cpus_1_3_0 = num_cpus_1_3_0_ rec {
-    dependencies = [ libc_0_2_21 ];
-  };
-  libc_0_2_21_features."default".from_num_cpus_1_3_0__default = true;
+  miniz_sys_0_1_10 = miniz_sys_0_1_10_ rec {
+    dependencies = [ libc_0_2_32 ];
+    buildDependencies = [ cc_1_0_0 ];
+  };
+  libc_0_2_32_features."default".from_miniz_sys_0_1_10__default = true;
+  num_bigint_0_1_40 = num_bigint_0_1_40_ rec {
+    dependencies = [ num_integer_0_1_35 num_traits_0_1_40 rand_0_3_17 rustc_serialize_0_3_24 ]
+      ++ (if lib.lists.any (x: x == "rand") features then [rand_0_3_17] else [])      ++ (if lib.lists.any (x: x == "rustc-serialize") features then [rustc_serialize_0_3_24] else []);
+    features = mkFeatures num_bigint_0_1_40_features;
+  };
+  num_bigint_0_1_40_features."".self = true;
+  num_bigint_0_1_40_features."rand".self_default = hasDefault num_bigint_0_1_40_features;
+  num_bigint_0_1_40_features."rustc-serialize".self_default = hasDefault num_bigint_0_1_40_features;
+  num_integer_0_1_35_features."default".from_num_bigint_0_1_40__default = true;
+  num_traits_0_1_40_features."default".from_num_bigint_0_1_40__default = true;
+  rand_0_3_17_features."default".from_num_bigint_0_1_40__default = true;
+  rustc_serialize_0_3_24_features."default".from_num_bigint_0_1_40__default = true;
+  serde_0_0_0_features."default".from_num_bigint_0_1_40__default = true;
+  num_integer_0_1_35 = num_integer_0_1_35_ rec {
+    dependencies = [ num_traits_0_1_40 ];
+  };
+  num_traits_0_1_40_features."default".from_num_integer_0_1_35__default = true;
+  num_iter_0_1_34 = num_iter_0_1_34_ rec {
+    dependencies = [ num_integer_0_1_35 num_traits_0_1_40 ];
+  };
+  num_integer_0_1_35_features."default".from_num_iter_0_1_34__default = true;
+  num_traits_0_1_40_features."default".from_num_iter_0_1_34__default = true;
+  num_rational_0_1_39 = num_rational_0_1_39_ rec {
+    dependencies = [ num_bigint_0_1_40 num_integer_0_1_35 num_traits_0_1_40 rustc_serialize_0_3_24 ]
+      ++ (if lib.lists.any (x: x == "num-bigint") features then [num_bigint_0_1_40] else [])      ++ (if lib.lists.any (x: x == "rustc-serialize") features then [rustc_serialize_0_3_24] else []);
+    features = mkFeatures num_rational_0_1_39_features;
+  };
+  num_rational_0_1_39_features."".self = true;
+  num_rational_0_1_39_features."num-bigint".self_bigint = hasFeature (num_rational_0_1_39_features."bigint" or {});
+  num_rational_0_1_39_features."bigint".self_default = hasDefault num_rational_0_1_39_features;
+  num_rational_0_1_39_features."rustc-serialize".self_default = hasDefault num_rational_0_1_39_features;
+  num_bigint_0_1_40_features."default".from_num_rational_0_1_39__default = true;
+  num_integer_0_1_35_features."default".from_num_rational_0_1_39__default = true;
+  num_traits_0_1_40_features."default".from_num_rational_0_1_39__default = true;
+  rustc_serialize_0_3_24_features."default".from_num_rational_0_1_39__default = true;
+  serde_0_0_0_features."default".from_num_rational_0_1_39__default = true;
+  num_traits_0_1_40 = num_traits_0_1_40_ rec {};
+  num_cpus_1_7_0 = num_cpus_1_7_0_ rec {
+    dependencies = [ libc_0_2_32 ];
+  };
+  libc_0_2_32_features."default".from_num_cpus_1_7_0__default = true;
   phf_0_7_21 = phf_0_7_21_ rec {
     dependencies = [ phf_shared_0_7_21 ];
     features = mkFeatures phf_0_7_21_features;
@@ -767,10 +769,10 @@ rec {
   phf_generator_0_7_21_features."default".from_phf_codegen_0_7_21__default = true;
   phf_shared_0_7_21_features."default".from_phf_codegen_0_7_21__default = true;
   phf_generator_0_7_21 = phf_generator_0_7_21_ rec {
-    dependencies = [ phf_shared_0_7_21 rand_0_3_15 ];
+    dependencies = [ phf_shared_0_7_21 rand_0_3_17 ];
   };
   phf_shared_0_7_21_features."default".from_phf_generator_0_7_21__default = true;
-  rand_0_3_15_features."default".from_phf_generator_0_7_21__default = true;
+  rand_0_3_17_features."default".from_phf_generator_0_7_21__default = true;
   phf_shared_0_7_21 = phf_shared_0_7_21_ rec {
     dependencies = [ siphasher_0_2_2 ];
     features = mkFeatures phf_shared_0_7_21_features;
@@ -778,101 +780,104 @@ rec {
   phf_shared_0_7_21_features."".self = true;
   siphasher_0_2_2_features."default".from_phf_shared_0_7_21__default = true;
   unicase_0_0_0_features."default".from_phf_shared_0_7_21__default = true;
-  pkg_config_0_3_9 = pkg_config_0_3_9_ rec {};
   png_0_5_2 = png_0_5_2_ rec {
-    dependencies = [ bitflags_0_7_0 flate2_0_2_19 inflate_0_1_1 num_iter_0_1_33 ]
-      ++ (if lib.lists.any (x: x == "flate2") features then [flate2_0_2_19] else []);
+    dependencies = [ bitflags_0_7_0 flate2_0_2_20 inflate_0_1_1 num_iter_0_1_34 ]
+      ++ (if lib.lists.any (x: x == "flate2") features then [flate2_0_2_20] else []);
     features = mkFeatures png_0_5_2_features;
   };
   png_0_5_2_features."".self = true;
   png_0_5_2_features."png-encoding".self_default = hasDefault png_0_5_2_features;
   png_0_5_2_features."flate2".self_png-encoding = hasFeature (png_0_5_2_features."png-encoding" or {});
   bitflags_0_7_0_features."default".from_png_0_5_2__default = true;
-  flate2_0_2_19_features."default".from_png_0_5_2__default = true;
+  flate2_0_2_20_features."default".from_png_0_5_2__default = true;
   inflate_0_1_1_features."default".from_png_0_5_2__default = true;
-  num_iter_0_1_33_features."default".from_png_0_5_2__default = true;
-  rand_0_3_15 = rand_0_3_15_ rec {
-    dependencies = [ libc_0_2_21 ];
-  };
-  libc_0_2_21_features."default".from_rand_0_3_15__default = true;
-  rayon_0_7_0 = rayon_0_7_0_ rec {
-    dependencies = [ rayon_core_1_0_0 ];
-    features = mkFeatures rayon_0_7_0_features;
-  };
-  rayon_0_7_0_features."".self = true;
-  rayon_core_1_0_0_features."unstable".from_rayon_0_7_0__unstable = hasFeature (rayon_0_7_0_features."unstable" or {});
-  rayon_core_1_0_0_features."default".from_rayon_0_7_0__default = true;
-  rayon_core_1_0_0 = rayon_core_1_0_0_ rec {
-    dependencies = [ deque_0_3_1 lazy_static_0_2_8 libc_0_2_21 num_cpus_1_3_0 rand_0_3_15 ];
-    features = mkFeatures rayon_core_1_0_0_features;
-  };
-  rayon_core_1_0_0_features."futures".self_unstable = hasFeature (rayon_core_1_0_0_features."unstable" or {});
-  deque_0_3_1_features."default".from_rayon_core_1_0_0__default = true;
-  futures_0_0_0_features."default".from_rayon_core_1_0_0__default = true;
-  lazy_static_0_2_8_features."default".from_rayon_core_1_0_0__default = true;
-  libc_0_2_21_features."default".from_rayon_core_1_0_0__default = true;
-  num_cpus_1_3_0_features."default".from_rayon_core_1_0_0__default = true;
-  rand_0_3_15_features."default".from_rayon_core_1_0_0__default = true;
-  rustc_serialize_0_3_23 = rustc_serialize_0_3_23_ rec {};
-  rustc_version_0_1_7 = rustc_version_0_1_7_ rec {
-    dependencies = [ semver_0_1_20 ];
-  };
-  semver_0_1_20_features."default".from_rustc_version_0_1_7__default = true;
-  scoped_threadpool_0_1_7 = scoped_threadpool_0_1_7_ rec {
-    features = mkFeatures scoped_threadpool_0_1_7_features;
-  };
-  scoped_threadpool_0_1_7_features."".self = true;
-  semver_0_1_20 = semver_0_1_20_ rec {};
-  serde_0_9_13 = serde_0_9_13_ rec {
+  num_iter_0_1_34_features."default".from_png_0_5_2__default = true;
+  rand_0_3_17 = rand_0_3_17_ rec {
+    dependencies = [ libc_0_2_32 ]
+      ++ (if kernel == "fuchsia" then [ fuchsia_zircon_0_2_1 ] else []);
+    features = mkFeatures rand_0_3_17_features;
+  };
+  rand_0_3_17_features."i128_support".self_nightly = hasFeature (rand_0_3_17_features."nightly" or {});
+  libc_0_2_32_features."default".from_rand_0_3_17__default = true;
+  fuchsia_zircon_0_2_1_features."default".from_rand_0_3_17__default = true;
+  rayon_0_8_2 = rayon_0_8_2_ rec {
+    dependencies = [ rayon_core_1_2_1 ];
+  };
+  rayon_core_1_2_1_features."default".from_rayon_0_8_2__default = true;
+  rayon_core_1_2_1 = rayon_core_1_2_1_ rec {
+    dependencies = [ coco_0_1_1 futures_0_1_16 lazy_static_0_2_9 libc_0_2_32 num_cpus_1_7_0 rand_0_3_17 ];
+  };
+  coco_0_1_1_features."default".from_rayon_core_1_2_1__default = true;
+  futures_0_1_16_features."default".from_rayon_core_1_2_1__default = true;
+  lazy_static_0_2_9_features."default".from_rayon_core_1_2_1__default = true;
+  libc_0_2_32_features."default".from_rayon_core_1_2_1__default = true;
+  num_cpus_1_7_0_features."default".from_rayon_core_1_2_1__default = true;
+  rand_0_3_17_features."default".from_rayon_core_1_2_1__default = true;
+  redox_syscall_0_1_31 = redox_syscall_0_1_31_ rec {};
+  redox_termios_0_1_1 = redox_termios_0_1_1_ rec {
+    dependencies = [ redox_syscall_0_1_31 ];
+  };
+  redox_syscall_0_1_31_features."default".from_redox_termios_0_1_1__default = true;
+  rustc_serialize_0_3_24 = rustc_serialize_0_3_24_ rec {};
+  scoped_threadpool_0_1_8 = scoped_threadpool_0_1_8_ rec {
+    features = mkFeatures scoped_threadpool_0_1_8_features;
+  };
+  scoped_threadpool_0_1_8_features."".self = true;
+  scopeguard_0_3_2 = scopeguard_0_3_2_ rec {
+    features = mkFeatures scopeguard_0_3_2_features;
+  };
+  scopeguard_0_3_2_features."use_std".self_default = hasDefault scopeguard_0_3_2_features;
+  serde_0_9_15 = serde_0_9_15_ rec {
     dependencies = [];
-    features = mkFeatures serde_0_9_13_features;
-  };
-  serde_0_9_13_features."unstable".self_alloc = hasFeature (serde_0_9_13_features."alloc" or {});
-  serde_0_9_13_features."alloc".self_collections = hasFeature (serde_0_9_13_features."collections" or {});
-  serde_0_9_13_features."std".self_default = hasDefault serde_0_9_13_features;
-  serde_0_9_13_features."serde_derive".self_derive = hasFeature (serde_0_9_13_features."derive" or {});
-  serde_0_9_13_features."serde_derive".self_playground = hasFeature (serde_0_9_13_features."playground" or {});
-  serde_0_9_13_features."unstable".self_unstable-testing = hasFeature (serde_0_9_13_features."unstable-testing" or {});
-  serde_0_9_13_features."std".self_unstable-testing = hasFeature (serde_0_9_13_features."unstable-testing" or {});
-  serde_derive_0_0_0_features."default".from_serde_0_9_13__default = true;
+    features = mkFeatures serde_0_9_15_features;
+  };
+  serde_0_9_15_features."unstable".self_alloc = hasFeature (serde_0_9_15_features."alloc" or {});
+  serde_0_9_15_features."alloc".self_collections = hasFeature (serde_0_9_15_features."collections" or {});
+  serde_0_9_15_features."std".self_default = hasDefault serde_0_9_15_features;
+  serde_0_9_15_features."serde_derive".self_derive = hasFeature (serde_0_9_15_features."derive" or {});
+  serde_0_9_15_features."serde_derive".self_playground = hasFeature (serde_0_9_15_features."playground" or {});
+  serde_0_9_15_features."unstable".self_unstable-testing = hasFeature (serde_0_9_15_features."unstable-testing" or {});
+  serde_0_9_15_features."std".self_unstable-testing = hasFeature (serde_0_9_15_features."unstable-testing" or {});
+  serde_derive_0_0_0_features."default".from_serde_0_9_15__default = true;
   serde_json_0_9_10 = serde_json_0_9_10_ rec {
-    dependencies = [ dtoa_0_4_1 itoa_0_3_1 num_traits_0_1_37 serde_0_9_13 ];
+    dependencies = [ dtoa_0_4_2 itoa_0_3_4 num_traits_0_1_40 serde_0_9_15 ];
     features = mkFeatures serde_json_0_9_10_features;
   };
   serde_json_0_9_10_features."linked-hash-map".self_preserve_order = hasFeature (serde_json_0_9_10_features."preserve_order" or {});
-  dtoa_0_4_1_features."default".from_serde_json_0_9_10__default = true;
-  itoa_0_3_1_features."default".from_serde_json_0_9_10__default = true;
+  dtoa_0_4_2_features."default".from_serde_json_0_9_10__default = true;
+  itoa_0_3_4_features."default".from_serde_json_0_9_10__default = true;
   linked_hash_map_0_0_0_features."default".from_serde_json_0_9_10__default = true;
-  num_traits_0_1_37_features."default".from_serde_json_0_9_10__default = true;
-  serde_0_9_13_features."default".from_serde_json_0_9_10__default = true;
+  num_traits_0_1_40_features."default".from_serde_json_0_9_10__default = true;
+  serde_0_9_15_features."default".from_serde_json_0_9_10__default = true;
   siphasher_0_2_2 = siphasher_0_2_2_ rec {
     dependencies = [];
   };
   clippy_0_0_0_features."default".from_siphasher_0_2_2__default = true;
   strsim_0_6_0 = strsim_0_6_0_ rec {};
-  target_build_utils_0_3_0 = target_build_utils_0_3_0_ rec {
+  target_build_utils_0_3_1 = target_build_utils_0_3_1_ rec {
     dependencies = [ phf_0_7_21 serde_json_0_9_10 ]
       ++ (if lib.lists.any (x: x == "serde_json") features then [serde_json_0_9_10] else []);
     buildDependencies = [ phf_codegen_0_7_21 ];
-    features = mkFeatures target_build_utils_0_3_0_features;
-  };
-  target_build_utils_0_3_0_features."".self = true;
-  target_build_utils_0_3_0_features."serde_json".self_default = hasDefault target_build_utils_0_3_0_features;
-  phf_0_7_21_features."default".from_target_build_utils_0_3_0__default = true;
-  serde_json_0_9_10_features."default".from_target_build_utils_0_3_0__default = true;
-  tempfile_2_1_5 = tempfile_2_1_5_ rec {
-    dependencies = [ rand_0_3_15 ]
-      ++ (if (kernel == "linux" || kernel == "darwin") then [ libc_0_2_21 ] else [])
+    features = mkFeatures target_build_utils_0_3_1_features;
+  };
+  target_build_utils_0_3_1_features."".self = true;
+  target_build_utils_0_3_1_features."serde_json".self_default = hasDefault target_build_utils_0_3_1_features;
+  phf_0_7_21_features."default".from_target_build_utils_0_3_1__default = true;
+  serde_json_0_9_10_features."default".from_target_build_utils_0_3_1__default = true;
+  tempfile_2_2_0 = tempfile_2_2_0_ rec {
+    dependencies = [ rand_0_3_17 ]
+      ++ (if kernel == "redox" then [ redox_syscall_0_1_31 ] else [])
+      ++ (if (kernel == "linux" || kernel == "darwin") then [ libc_0_2_32 ] else [])
       ++ (if kernel == "windows" then [ kernel32_sys_0_2_2 winapi_0_2_8 ] else []);
-    buildDependencies = [ rustc_version_0_1_7 ];
   };
-  rand_0_3_15_features."default".from_tempfile_2_1_5__default = true;
-  libc_0_2_21_features."default".from_tempfile_2_1_5__default = true;
-  kernel32_sys_0_2_2_features."default".from_tempfile_2_1_5__default = true;
-  winapi_0_2_8_features."default".from_tempfile_2_1_5__default = true;
+  rand_0_3_17_features."default".from_tempfile_2_2_0__default = true;
+  redox_syscall_0_1_31_features."default".from_tempfile_2_2_0__default = true;
+  libc_0_2_32_features."default".from_tempfile_2_2_0__default = true;
+  kernel32_sys_0_2_2_features."default".from_tempfile_2_2_0__default = true;
+  winapi_0_2_8_features."default".from_tempfile_2_2_0__default = true;
   term_size_0_3_0 = term_size_0_3_0_ rec {
     dependencies = []
-      ++ (if !(kernel == "windows") then [ libc_0_2_21 ] else [])
+      ++ (if !(kernel == "windows") then [ libc_0_2_32 ] else [])
       ++ (if kernel == "windows" then [ kernel32_sys_0_2_2 winapi_0_2_8 ] else []);
     features = mkFeatures term_size_0_3_0_features;
   };
@@ -881,82 +886,92 @@ rec {
   term_size_0_3_0_features."lints".self_travis = hasFeature (term_size_0_3_0_features."travis" or {});
   term_size_0_3_0_features."nightly".self_travis = hasFeature (term_size_0_3_0_features."travis" or {});
   clippy_0_0_0_features."default".from_term_size_0_3_0__default = true;
-  libc_0_2_21_features."default".from_term_size_0_3_0__default = true;
+  libc_0_2_32_features."default".from_term_size_0_3_0__default = true;
   kernel32_sys_0_2_2_features."default".from_term_size_0_3_0__default = true;
   winapi_0_2_8_features."default".from_term_size_0_3_0__default = true;
-  toml_0_2_1 = toml_0_2_1_ rec {
-    dependencies = [];
-  };
-  toml_0_2_1_features."rustc-serialize".self_default = hasDefault toml_0_2_1_features;
-  rustc_serialize_0_0_0_features."default".from_toml_0_2_1__default = true;
-  serde_0_0_0_features."default".from_toml_0_2_1__default = true;
-  unicode_segmentation_1_1_0 = unicode_segmentation_1_1_0_ rec {
-    features = mkFeatures unicode_segmentation_1_1_0_features;
-  };
-  unicode_segmentation_1_1_0_features."".self = true;
+  termion_1_5_1 = termion_1_5_1_ rec {
+    dependencies = (if !(kernel == "redox") then [ libc_0_2_32 ] else [])
+      ++ (if kernel == "redox" then [ redox_syscall_0_1_31 redox_termios_0_1_1 ] else []);
+  };
+  libc_0_2_32_features."default".from_termion_1_5_1__default = true;
+  redox_syscall_0_1_31_features."default".from_termion_1_5_1__default = true;
+  redox_termios_0_1_1_features."default".from_termion_1_5_1__default = true;
+  textwrap_0_8_0 = textwrap_0_8_0_ rec {
+    dependencies = [ term_size_0_3_0 unicode_width_0_1_4 ];
+  };
+  hyphenation_0_0_0_features."default".from_textwrap_0_8_0__default = true;
+  term_size_0_3_0_features."default".from_textwrap_0_8_0__default = true;
+  unicode_width_0_1_4_features."default".from_textwrap_0_8_0__default = true;
   unicode_width_0_1_4 = unicode_width_0_1_4_ rec {
     features = mkFeatures unicode_width_0_1_4_features;
   };
   unicode_width_0_1_4_features."".self = true;
-  vec_map_0_7_0 = vec_map_0_7_0_ rec {
+  vec_map_0_8_0 = vec_map_0_8_0_ rec {
     dependencies = [];
-    features = mkFeatures vec_map_0_7_0_features;
-  };
-  vec_map_0_7_0_features."serde".self_eders = hasFeature (vec_map_0_7_0_features."eders" or {});
-  vec_map_0_7_0_features."serde_derive".self_eders = hasFeature (vec_map_0_7_0_features."eders" or {});
-  serde_0_0_0_features."default".from_vec_map_0_7_0__default = true;
-  serde_derive_0_0_0_features."default".from_vec_map_0_7_0__default = true;
-  way_cooler_bg_0_2_1 = way_cooler_bg_0_2_1_ rec {
-    dependencies = [ byteorder_0_5_3 clap_2_23_2 dbus_0_5_2 image_0_10_4 tempfile_2_1_5 wayland_client_0_6_2 wayland_sys_0_6_0 ];
-  };
-  byteorder_0_5_3_features."default".from_way_cooler_bg_0_2_1__default = true;
-  clap_2_23_2_features."default".from_way_cooler_bg_0_2_1__default = true;
-  dbus_0_5_2_features."default".from_way_cooler_bg_0_2_1__default = true;
-  image_0_10_4_features."default".from_way_cooler_bg_0_2_1__default = true;
-  tempfile_2_1_5_features."default".from_way_cooler_bg_0_2_1__default = true;
-  wayland_client_0_6_2_features."cursor".from_way_cooler_bg_0_2_1 = true;
-  wayland_client_0_6_2_features."dlopen".from_way_cooler_bg_0_2_1 = true;
-  wayland_client_0_6_2_features."default".from_way_cooler_bg_0_2_1__default = true;
-  wayland_sys_0_6_0_features."client".from_way_cooler_bg_0_2_1 = true;
-  wayland_sys_0_6_0_features."dlopen".from_way_cooler_bg_0_2_1 = true;
-  wayland_sys_0_6_0_features."default".from_way_cooler_bg_0_2_1__default = true;
-  wayland_client_0_6_2 = wayland_client_0_6_2_ rec {
-    dependencies = [ bitflags_0_6_0 libc_0_2_21 wayland_sys_0_6_0 ];
-    buildDependencies = [ wayland_scanner_0_6_0 ];
-    features = mkFeatures wayland_client_0_6_2_features;
-  };
-  wayland_client_0_6_2_features."wp-presentation_time".self_all_stable_protocols = hasFeature (wayland_client_0_6_2_features."all_stable_protocols" or {});
-  wayland_client_0_6_2_features."wp-viewporter".self_all_stable_protocols = hasFeature (wayland_client_0_6_2_features."all_stable_protocols" or {});
-  wayland_client_0_6_2_features."unstable-protocols".self_all_unstable_protocols = hasFeature (wayland_client_0_6_2_features."all_unstable_protocols" or {});
-  wayland_client_0_6_2_features."wpu-xdg_shell".self_all_unstable_protocols = hasFeature (wayland_client_0_6_2_features."all_unstable_protocols" or {});
-  bitflags_0_6_0_features."default".from_wayland_client_0_6_2__default = true;
-  lazy_static_0_0_0_features."default".from_wayland_client_0_6_2__default = true;
-  libc_0_2_21_features."default".from_wayland_client_0_6_2__default = true;
-  wayland_sys_0_6_0_features."client".from_wayland_client_0_6_2 = true;
-  wayland_sys_0_6_0_features."cursor".from_wayland_client_0_6_2__cursor = hasFeature (wayland_client_0_6_2_features."cursor" or {});
-  wayland_sys_0_6_0_features."dlopen".from_wayland_client_0_6_2__dlopen = hasFeature (wayland_client_0_6_2_features."dlopen" or {});
-  wayland_sys_0_6_0_features."egl".from_wayland_client_0_6_2__egl = hasFeature (wayland_client_0_6_2_features."egl" or {});
-  wayland_sys_0_6_0_features."default".from_wayland_client_0_6_2__default = true;
-  wayland_scanner_0_6_0 = wayland_scanner_0_6_0_ rec {
-    dependencies = [ xml_rs_0_3_6 ];
-  };
-  xml_rs_0_3_6_features."default".from_wayland_scanner_0_6_0__default = true;
-  wayland_sys_0_6_0 = wayland_sys_0_6_0_ rec {
-    dependencies = [ dlib_0_3_1 lazy_static_0_1_16 ]
-      ++ (if lib.lists.any (x: x == "lazy_static") features then [lazy_static_0_1_16] else []);
-    features = mkFeatures wayland_sys_0_6_0_features;
-  };
-  wayland_sys_0_6_0_features."".self = true;
-  wayland_sys_0_6_0_features."lazy_static".self_dlopen = hasFeature (wayland_sys_0_6_0_features."dlopen" or {});
-  wayland_sys_0_6_0_features."libc".self_server = hasFeature (wayland_sys_0_6_0_features."server" or {});
-  dlib_0_3_1_features."dlopen".from_wayland_sys_0_6_0__dlopen = hasFeature (wayland_sys_0_6_0_features."dlopen" or {});
-  dlib_0_3_1_features."default".from_wayland_sys_0_6_0__default = true;
-  lazy_static_0_1_16_features."default".from_wayland_sys_0_6_0__default = true;
-  libc_0_0_0_features."default".from_wayland_sys_0_6_0__default = true;
+    features = mkFeatures vec_map_0_8_0_features;
+  };
+  vec_map_0_8_0_features."serde".self_eders = hasFeature (vec_map_0_8_0_features."eders" or {});
+  vec_map_0_8_0_features."serde_derive".self_eders = hasFeature (vec_map_0_8_0_features."eders" or {});
+  serde_0_0_0_features."default".from_vec_map_0_8_0__default = true;
+  serde_derive_0_0_0_features."default".from_vec_map_0_8_0__default = true;
+  way_cooler_client_helpers_0_1_0 = way_cooler_client_helpers_0_1_0_ rec {
+    dependencies = [ wayland_client_0_9_10 wayland_sys_0_9_10 ];
+  };
+  wayland_client_0_9_10_features."cursor".from_way_cooler_client_helpers_0_1_0 = true;
+  wayland_client_0_9_10_features."dlopen".from_way_cooler_client_helpers_0_1_0 = true;
+  wayland_client_0_9_10_features."default".from_way_cooler_client_helpers_0_1_0__default = true;
+  wayland_sys_0_9_10_features."client".from_way_cooler_client_helpers_0_1_0 = true;
+  wayland_sys_0_9_10_features."dlopen".from_way_cooler_client_helpers_0_1_0 = true;
+  wayland_sys_0_9_10_features."default".from_way_cooler_client_helpers_0_1_0__default = true;
+  wayland_client_0_9_10 = wayland_client_0_9_10_ rec {
+    dependencies = [ bitflags_0_9_1 libc_0_2_32 wayland_sys_0_9_10 ];
+    buildDependencies = [ wayland_scanner_0_9_10 ];
+    features = mkFeatures wayland_client_0_9_10_features;
+  };
+  wayland_client_0_9_10_features."egl".self_default = hasDefault wayland_client_0_9_10_features;
+  wayland_client_0_9_10_features."cursor".self_default = hasDefault wayland_client_0_9_10_features;
+  bitflags_0_9_1_features."default".from_wayland_client_0_9_10__default = true;
+  libc_0_2_32_features."default".from_wayland_client_0_9_10__default = true;
+  wayland_sys_0_9_10_features."client".from_wayland_client_0_9_10 = true;
+  wayland_sys_0_9_10_features."cursor".from_wayland_client_0_9_10__cursor = hasFeature (wayland_client_0_9_10_features."cursor" or {});
+  wayland_sys_0_9_10_features."dlopen".from_wayland_client_0_9_10__dlopen = hasFeature (wayland_client_0_9_10_features."dlopen" or {});
+  wayland_sys_0_9_10_features."egl".from_wayland_client_0_9_10__egl = hasFeature (wayland_client_0_9_10_features."egl" or {});
+  wayland_sys_0_9_10_features."default".from_wayland_client_0_9_10__default = true;
+  wayland_scanner_0_9_10 = wayland_scanner_0_9_10_ rec {
+    dependencies = [ xml_rs_0_6_1 ];
+  };
+  xml_rs_0_6_1_features."default".from_wayland_scanner_0_9_10__default = true;
+  wayland_sys_0_9_10 = wayland_sys_0_9_10_ rec {
+    dependencies = [ dlib_0_3_1 lazy_static_0_2_9 ]
+      ++ (if lib.lists.any (x: x == "lazy_static") features then [lazy_static_0_2_9] else []);
+    features = mkFeatures wayland_sys_0_9_10_features;
+  };
+  wayland_sys_0_9_10_features."".self = true;
+  wayland_sys_0_9_10_features."lazy_static".self_dlopen = hasFeature (wayland_sys_0_9_10_features."dlopen" or {});
+  wayland_sys_0_9_10_features."libc".self_server = hasFeature (wayland_sys_0_9_10_features."server" or {});
+  dlib_0_3_1_features."dlopen".from_wayland_sys_0_9_10__dlopen = hasFeature (wayland_sys_0_9_10_features."dlopen" or {});
+  dlib_0_3_1_features."default".from_wayland_sys_0_9_10__default = true;
+  lazy_static_0_2_9_features."default".from_wayland_sys_0_9_10__default = true;
+  libc_0_0_0_features."default".from_wayland_sys_0_9_10__default = true;
+  wc_bg_0_3_0 = wc_bg_0_3_0_ rec {
+    dependencies = [ byteorder_0_5_3 clap_2_26_2 image_0_10_4 tempfile_2_2_0 way_cooler_client_helpers_0_1_0 wayland_client_0_9_10 wayland_sys_0_9_10 ];
+    buildDependencies = [ wayland_scanner_0_9_10 ];
+  };
+  byteorder_0_5_3_features."default".from_wc_bg_0_3_0__default = true;
+  clap_2_26_2_features."default".from_wc_bg_0_3_0__default = true;
+  image_0_10_4_features."default".from_wc_bg_0_3_0__default = true;
+  tempfile_2_2_0_features."default".from_wc_bg_0_3_0__default = true;
+  way_cooler_client_helpers_0_1_0_features."default".from_wc_bg_0_3_0__default = true;
+  wayland_client_0_9_10_features."cursor".from_wc_bg_0_3_0 = true;
+  wayland_client_0_9_10_features."dlopen".from_wc_bg_0_3_0 = true;
+  wayland_client_0_9_10_features."default".from_wc_bg_0_3_0__default = true;
+  wayland_sys_0_9_10_features."client".from_wc_bg_0_3_0 = true;
+  wayland_sys_0_9_10_features."dlopen".from_wc_bg_0_3_0 = true;
+  wayland_sys_0_9_10_features."default".from_wc_bg_0_3_0__default = true;
   winapi_0_2_8 = winapi_0_2_8_ rec {};
   winapi_build_0_1_1 = winapi_build_0_1_1_ rec {};
-  xml_rs_0_3_6 = xml_rs_0_3_6_ rec {
-    dependencies = [ bitflags_0_7_0 ];
+  xml_rs_0_6_1 = xml_rs_0_6_1_ rec {
+    dependencies = [ bitflags_0_9_1 ];
   };
-  bitflags_0_7_0_features."default".from_xml_rs_0_3_6__default = true;
+  bitflags_0_9_1_features."default".from_xml_rs_0_6_1__default = true;
 }
diff --git a/pkgs/applications/window-managers/way-cooler/wc-grab.nix b/pkgs/applications/window-managers/way-cooler/wc-grab.nix
index bc5d937206de..5ecc4b16d925 100644
--- a/pkgs/applications/window-managers/way-cooler/wc-grab.nix
+++ b/pkgs/applications/window-managers/way-cooler/wc-grab.nix
@@ -288,11 +288,11 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0jawvi83b1nm101nam0w71kdyh7cy3fr0l9qj1hfcjvzvihfk2l1";
       inherit dependencies buildDependencies features;
     };
-    wc_grab_0_2_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    wc_grab_0_3_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "wc-grab";
-      version = "0.2.0";
+      version = "0.3.0";
       authors = [ "Timidger <APragmaticPlace@gmail.com>" ];
-      src = ./.;
+      sha256 = "02dkjxffzh38h3hiwfypkjv0g8dsfkp9wk20j04x4qydg4dr8a8h";
       inherit dependencies buildDependencies features;
     };
     winapi_0_2_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -551,12 +551,12 @@ rec {
   vec_map_0_7_0_features."serde_derive".self_eders = hasFeature (vec_map_0_7_0_features."eders" or {});
   serde_0_0_0_features."default".from_vec_map_0_7_0__default = true;
   serde_derive_0_0_0_features."default".from_vec_map_0_7_0__default = true;
-  wc_grab_0_2_0 = wc_grab_0_2_0_ rec {
+  wc_grab_0_3_0 = wc_grab_0_3_0_ rec {
     dependencies = [ clap_2_22_0 dbus_0_5_2 image_0_12_3 ];
   };
-  clap_2_22_0_features."default".from_wc_grab_0_2_0__default = true;
-  dbus_0_5_2_features."default".from_wc_grab_0_2_0__default = true;
-  image_0_12_3_features."default".from_wc_grab_0_2_0__default = true;
+  clap_2_22_0_features."default".from_wc_grab_0_3_0__default = true;
+  dbus_0_5_2_features."default".from_wc_grab_0_3_0__default = true;
+  image_0_12_3_features."default".from_wc_grab_0_3_0__default = true;
   winapi_0_2_8 = winapi_0_2_8_ rec {};
   winapi_build_0_1_1 = winapi_build_0_1_1_ rec {};
 }
diff --git a/pkgs/applications/window-managers/way-cooler/wc-lock.nix b/pkgs/applications/window-managers/way-cooler/wc-lock.nix
index 634288cfca80..d38db8af73ae 100644
--- a/pkgs/applications/window-managers/way-cooler/wc-lock.nix
+++ b/pkgs/applications/window-managers/way-cooler/wc-lock.nix
@@ -53,6 +53,20 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0zsr6b0m0yl5c0yy92nq7srfpczd1dx1xqcx3rlm5fbl8si9clqx";
       inherit dependencies buildDependencies features;
     };
+    byteorder_1_1_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "byteorder";
+      version = "1.1.0";
+      authors = [ "Andrew Gallant <jamslam@gmail.com>" ];
+      sha256 = "1i2n0161jm00zvzh4bncgv9zrwa6ydbxdn5j4bx0wwn7rvi9zycp";
+      inherit dependencies buildDependencies features;
+    };
+    cc_1_0_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "cc";
+      version = "1.0.0";
+      authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
+      sha256 = "1s5ha0k6cdy1049a5kpzvhnjc9hjvi18zrcr5dmbqpd03ag751g1";
+      inherit dependencies buildDependencies features;
+    };
     clap_2_24_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "clap";
       version = "2.24.2";
@@ -60,6 +74,27 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0028bkzafprs6n7ing8lnf7iss2a2zq17qmgadipgdfgvww43rmv";
       inherit dependencies buildDependencies features;
     };
+    coco_0_1_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "coco";
+      version = "0.1.1";
+      authors = [ "Stjepan Glavina <stjepang@gmail.com>" ];
+      sha256 = "0hvj4jaj9y6i38c4dkii8nqq98cgx3kyx78cjqkdvk0aqq5sfr94";
+      inherit dependencies buildDependencies features;
+    };
+    color_quant_1_0_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "color_quant";
+      version = "1.0.0";
+      authors = [ "nwin <nwin@users.noreply.github.com>" ];
+      sha256 = "0jwr40lr115zm2bydk1wja12gcxrmgsx0n1z1pipq00sab71maaj";
+      inherit dependencies buildDependencies features;
+    };
+    dbus_0_5_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "dbus";
+      version = "0.5.4";
+      authors = [ "David Henningsson <diwic@ubuntu.com>" ];
+      sha256 = "0qr62splq38b8vfjvpcpk9ph21d63ya7vd2vifs5wc8jzwc309yn";
+      inherit dependencies buildDependencies features;
+    };
     dlib_0_3_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "dlib";
       version = "0.3.1";
@@ -74,6 +109,34 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0mgg4r90yby68qg7y8csbclhsm53ac26vsyq615viq535plllhzw";
       inherit dependencies buildDependencies features;
     };
+    either_1_2_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "either";
+      version = "1.2.0";
+      authors = [ "bluss" ];
+      sha256 = "0l72xaf1kwzgbl3andf3d2ggz7km9059rbmp90iywww8inlnqppp";
+      inherit dependencies buildDependencies features;
+    };
+    enum_primitive_0_1_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "enum_primitive";
+      version = "0.1.1";
+      authors = [ "Anders Kaseorg <andersk@mit.edu>" ];
+      sha256 = "1a225rlsz7sz3nn14dar71kp2f9v08s3rwl6j55xp51mv01f695y";
+      inherit dependencies buildDependencies features;
+    };
+    error_chain_0_10_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "error-chain";
+      version = "0.10.0";
+      authors = [ "Brian Anderson <banderson@mozilla.com>" "Paul Colomiets <paul@colomiets.name>" "Colin Kiegel <kiegel@gmx.de>" "Yamakaky <yamakaky@yamaworld.fr>" ];
+      sha256 = "1xxbzd8cjlpzsb9fsih7mdnndhzrvykj0w77yg90qc85az1xwy5z";
+      inherit dependencies buildDependencies features;
+    };
+    flate2_0_2_20_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "flate2";
+      version = "0.2.20";
+      authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
+      sha256 = "1am0d2vmqym1vcg7rvv516vpcrbhdn1jisy0q03r3nbzdzh54ppl";
+      inherit dependencies buildDependencies features;
+    };
     fs2_0_2_5_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "fs2";
       version = "0.2.5";
@@ -81,6 +144,13 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0j6l5r95jigbl0lgkm69c82dzq10jipjbm9qnni147hb45gyw790";
       inherit dependencies buildDependencies features;
     };
+    futures_0_1_16_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "futures";
+      version = "0.1.16";
+      authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
+      sha256 = "0ndk8cl6l600a95q8il2c3y38jz50nhfsczps0nziadqdd45gy2b";
+      inherit dependencies buildDependencies features;
+    };
     gcc_0_3_50_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "gcc";
       version = "0.3.50";
@@ -88,6 +158,35 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "032izcbbyiakv9ck5j3s27p3ddx4468n7qpaxgwi5iswmimjaaj0";
       inherit dependencies buildDependencies features;
     };
+    gif_0_9_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "gif";
+      version = "0.9.2";
+      authors = [ "nwin <nwin@users.noreply.github.com>" ];
+      sha256 = "0dl76jrn6127w3bdg2b58p5psf8fpnbzdxdkw1i35ac8dn4vxcqa";
+      inherit dependencies buildDependencies features;
+    };
+    glob_0_2_11_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "glob";
+      version = "0.2.11";
+      authors = [ "The Rust Project Developers" ];
+      sha256 = "104389jjxs8r2f5cc9p0axhjmndgln60ih5x4f00ccgg9d3zarlf";
+      inherit dependencies buildDependencies features;
+    };
+    image_0_10_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "image";
+      version = "0.10.4";
+      authors = [ "ccgn" "bvssvni <bvssvni@gmail.com>" "nwin" "TyOverby <ty@pre-alpha.com>" ];
+      sha256 = "1pwrs7k5760b38i1lg872x9q2zc6xvhs7mjhlzvjnr5p85zx2fbw";
+      libPath = "./src/lib.rs";
+      inherit dependencies buildDependencies features;
+    };
+    inflate_0_1_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "inflate";
+      version = "0.1.1";
+      authors = [ "nwin <nwin@users.noreply.github.com>" ];
+      sha256 = "112kh9hjcjjxdybl032mdhpwnr3qxw8j0ch6hwanwpcf3gz42g1h";
+      inherit dependencies buildDependencies features;
+    };
     itoa_0_3_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "itoa";
       version = "0.3.1";
@@ -95,6 +194,13 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0jp1wvfw0qqbyz0whbycp7xr5nx1ds5plh4wsfyj503xmjf9ab4k";
       inherit dependencies buildDependencies features;
     };
+    jpeg_decoder_0_1_13_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "jpeg-decoder";
+      version = "0.1.13";
+      authors = [ "Ulf Nilsson <kaksmet@gmail.com>" ];
+      sha256 = "0w16gbywlm9p0p3wx34b85q4d1izrx89afcsxlc6g11cx2js4fa2";
+      inherit dependencies buildDependencies features;
+    };
     kernel32_sys_0_2_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "kernel32-sys";
       version = "0.2.2";
@@ -104,13 +210,6 @@ let kernel = buildPlatform.parsed.kernel.name;
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
-    lazy_static_0_1_16_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "lazy_static";
-      version = "0.1.16";
-      authors = [ "Marvin Löbel <loebel.marvin@gmail.com>" ];
-      sha256 = "0lc5ixs5bmnc43lfri2ynh9393l7vs0z3sw2v5rkaady2ivnznpc";
-      inherit dependencies buildDependencies features;
-    };
     lazy_static_0_2_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "lazy_static";
       version = "0.2.8";
@@ -125,6 +224,14 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1i29f6k26fmv81c5bjc6hw2j95sd01h9ad66qxdc755b24xfa9jm";
       inherit dependencies buildDependencies features;
     };
+    libdbus_sys_0_1_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "libdbus-sys";
+      version = "0.1.1";
+      authors = [ "David Henningsson <diwic@ubuntu.com>" ];
+      sha256 = "14kpislv2zazmgv5f8by4zkgkjxd0cwab8z6621kskjdwyir1wpy";
+      build = "build.rs";
+      inherit dependencies buildDependencies features;
+    };
     libloading_0_3_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "libloading";
       version = "0.3.4";
@@ -133,6 +240,13 @@ let kernel = buildPlatform.parsed.kernel.name;
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
+    lzw_0_10_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "lzw";
+      version = "0.10.0";
+      authors = [ "nwin <nwin@users.noreply.github.com>" ];
+      sha256 = "1cfsy2w26kbz9bjaqp9dh1wyyh47rpmhwvj4jpc1rmffbf438fvb";
+      inherit dependencies buildDependencies features;
+    };
     memmap_0_4_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "memmap";
       version = "0.4.0";
@@ -140,6 +254,51 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0q2gm5p8n9najc8kccbxxkannmnjh85rin4k8d4y1kg5ymdp6kll";
       inherit dependencies buildDependencies features;
     };
+    metadeps_1_1_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "metadeps";
+      version = "1.1.2";
+      authors = [ "Josh Triplett <josh@joshtriplett.org>" ];
+      sha256 = "00dpxjls9fq6fs5gr9v3hkqxmb1zwnhh8b56q3dnzghppjf3ivk3";
+      inherit dependencies buildDependencies features;
+    };
+    miniz_sys_0_1_10_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "miniz-sys";
+      version = "0.1.10";
+      authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
+      sha256 = "11vg6phafxil87nbxgrlhcx5hjr3145wsbwwkfmibvnmzxfdmvln";
+      libPath = "lib.rs";
+      libName = "miniz_sys";
+      build = "build.rs";
+      inherit dependencies buildDependencies features;
+    };
+    num_bigint_0_1_40_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "num-bigint";
+      version = "0.1.40";
+      authors = [ "The Rust Project Developers" ];
+      sha256 = "0pkxd9mb4chdbipprxjc8ll7kjh79n278s2z663zmd80yg5xi788";
+      inherit dependencies buildDependencies features;
+    };
+    num_integer_0_1_35_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "num-integer";
+      version = "0.1.35";
+      authors = [ "The Rust Project Developers" ];
+      sha256 = "0xybj8isi9b6wc646d5rc043i8l8j6wy0vrl4pn995qms9fxbbcc";
+      inherit dependencies buildDependencies features;
+    };
+    num_iter_0_1_34_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "num-iter";
+      version = "0.1.34";
+      authors = [ "The Rust Project Developers" ];
+      sha256 = "02cld7x9dzbqbs6sxxzq1i22z3awlcd6ljkgvhkfr9rsnaxphzl9";
+      inherit dependencies buildDependencies features;
+    };
+    num_rational_0_1_39_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "num-rational";
+      version = "0.1.39";
+      authors = [ "The Rust Project Developers" ];
+      sha256 = "1qsacdfp97zgpajc2pgbrbga3yag1f0k7yz0gi78vd165gxdwk3m";
+      inherit dependencies buildDependencies features;
+    };
     num_traits_0_1_37_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "num-traits";
       version = "0.1.37";
@@ -147,6 +306,13 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0rwzfmdjq6iz6plva2gi7agvy1w9sjs7aqjh0p115w57xiix2224";
       inherit dependencies buildDependencies features;
     };
+    num_cpus_1_6_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "num_cpus";
+      version = "1.6.2";
+      authors = [ "Sean McArthur <sean.monstar@gmail.com>" ];
+      sha256 = "0wxfzxsk05xbkph5qcvdqyi334zn0pnpahzi7n7iagxbb68145rm";
+      inherit dependencies buildDependencies features;
+    };
     phf_0_7_21_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "phf";
       version = "0.7.21";
@@ -177,6 +343,20 @@ let kernel = buildPlatform.parsed.kernel.name;
       libPath = "src/lib.rs";
       inherit dependencies buildDependencies features;
     };
+    pkg_config_0_3_9_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "pkg-config";
+      version = "0.3.9";
+      authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
+      sha256 = "06k8fxgrsrxj8mjpjcq1n7mn2p1shpxif4zg9y5h09c7vy20s146";
+      inherit dependencies buildDependencies features;
+    };
+    png_0_5_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "png";
+      version = "0.5.2";
+      authors = [ "nwin <nwin@users.noreply.github.com>" ];
+      sha256 = "1pgann3f1ysgf8y1acw86v4s3ji1xk85ri353biyvh4i1cpn1g3q";
+      inherit dependencies buildDependencies features;
+    };
     rand_0_3_15_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "rand";
       version = "0.3.15";
@@ -184,6 +364,28 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1fs30rc1xic40s1n7l3y7pxzfifpy03mgrvhy5ggp5p7zjfv3rr8";
       inherit dependencies buildDependencies features;
     };
+    rayon_0_8_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "rayon";
+      version = "0.8.2";
+      authors = [ "Niko Matsakis <niko@alum.mit.edu>" "Josh Stone <cuviper@gmail.com>" ];
+      sha256 = "0d0mddg1k75hb9138pn8lysy2095jijrinskqbpgfr73s0jx6dq8";
+      inherit dependencies buildDependencies features;
+    };
+    rayon_core_1_2_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "rayon-core";
+      version = "1.2.1";
+      authors = [ "Niko Matsakis <niko@alum.mit.edu>" "Josh Stone <cuviper@gmail.com>" ];
+      sha256 = "12xv2r0dqrgvla24bl5mfvcw0599dlhrj0mx620nq95nyds753kk";
+      build = "build.rs";
+      inherit dependencies buildDependencies features;
+    };
+    rustc_serialize_0_3_24_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "rustc-serialize";
+      version = "0.3.24";
+      authors = [ "The Rust Project Developers" ];
+      sha256 = "0rfk6p66mqkd3g36l0ddlv2rvnp1mp3lrq5frq9zz5cbnz5pmmxn";
+      inherit dependencies buildDependencies features;
+    };
     rustc_version_0_1_7_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "rustc_version";
       version = "0.1.7";
@@ -191,6 +393,20 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0plm9pbyvcwfibd0kbhzil9xmr1bvqi8fgwlfw0x4vali8s6s99p";
       inherit dependencies buildDependencies features;
     };
+    scoped_threadpool_0_1_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "scoped_threadpool";
+      version = "0.1.8";
+      authors = [ "Marvin Löbel <loebel.marvin@gmail.com>" ];
+      sha256 = "1al42hqbbijpah9bc6hw9c49nhnyrc0sj274ja1q3k9305c3s5a6";
+      inherit dependencies buildDependencies features;
+    };
+    scopeguard_0_3_2_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "scopeguard";
+      version = "0.3.2";
+      authors = [ "bluss" ];
+      sha256 = "0xlvfawva4fnp6kwr5xjwf0q2d1w6di81nhfby1sa55xj1ia5zs2";
+      inherit dependencies buildDependencies features;
+    };
     semver_0_1_20_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "semver";
       version = "0.1.20";
@@ -249,6 +465,13 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "054d5avad49sy5nfaaaphai4kv4rmdh6q0npchnvdhpxp02lcfhs";
       inherit dependencies buildDependencies features;
     };
+    toml_0_2_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "toml";
+      version = "0.2.1";
+      authors = [ "Alex Crichton <alex@alexcrichton.com>" ];
+      sha256 = "0p4rkaqhmk4fp6iqpxfgp3p98hxhbs2wmla3fq531n875h922yqs";
+      inherit dependencies buildDependencies features;
+    };
     unicode_segmentation_1_2_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "unicode-segmentation";
       version = "1.2.0";
@@ -270,6 +493,13 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "07sgxp3cf1a4cxm9n3r27fcvqmld32bl2576mrcahnvm34j11xay";
       inherit dependencies buildDependencies features;
     };
+    way_cooler_client_helpers_0_1_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+      crateName = "way-cooler-client-helpers";
+      version = "0.1.0";
+      authors = [ "Timidger <APragmaticPlace@gmail.com>" ];
+      sha256 = "0749lh5crd0rhq4dxij9mb3y5902laazjd01l6ci5782bjfk4s39";
+      inherit dependencies buildDependencies features;
+    };
     wayland_client_0_9_6_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "wayland-client";
       version = "0.9.6";
@@ -292,13 +522,6 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "1w5cyc48g4x5w3rakb4sji5328rl5yph1abmjbh5h4slkm4n76g1";
       inherit dependencies buildDependencies features;
     };
-    wayland_sys_0_6_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
-      crateName = "wayland-sys";
-      version = "0.6.0";
-      authors = [ "Victor Berger <victor.berger@m4x.org>" ];
-      sha256 = "0m6db0kld2d4xv4ai9kxlqrh362hwi0030b4zbss0sfha1hx5mfl";
-      inherit dependencies buildDependencies features;
-    };
     wayland_sys_0_9_6_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "wayland-sys";
       version = "0.9.6";
@@ -306,11 +529,11 @@ let kernel = buildPlatform.parsed.kernel.name;
       sha256 = "0izw50pmj1r10hmr29gi8ps01avs6zjwisywijlq7wr268h6yxcg";
       inherit dependencies buildDependencies features;
     };
-    wc_lock_0_1_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    wc_lock_0_2_1_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "wc-lock";
-      version = "0.1.0";
+      version = "0.2.1";
       authors = [ "Timidger <APragmaticPlace@gmail.com>" ];
-      sha256 = "1fwfqzhqa8zqxx18amc129xfp1lrb7y9qxi92jqr856xiq4r8ypk";
+      sha256 = "0ikmir7azihxiyzgb0wnvk81yinmn2l6k93bnb1qg4k704zcyq84";
       build = "build.rs";
       inherit dependencies buildDependencies features;
     };
@@ -359,6 +582,16 @@ rec {
     features = mkFeatures byteorder_0_5_3_features;
   };
   byteorder_0_5_3_features."std".self_default = hasDefault byteorder_0_5_3_features;
+  byteorder_1_1_0 = byteorder_1_1_0_ rec {
+    features = mkFeatures byteorder_1_1_0_features;
+  };
+  byteorder_1_1_0_features."std".self_default = hasDefault byteorder_1_1_0_features;
+  cc_1_0_0 = cc_1_0_0_ rec {
+    dependencies = [];
+    features = mkFeatures cc_1_0_0_features;
+  };
+  cc_1_0_0_features."rayon".self_parallel = hasFeature (cc_1_0_0_features."parallel" or {});
+  rayon_0_0_0_features."default".from_cc_1_0_0__default = true;
   clap_2_24_2 = clap_2_24_2_ rec {
     dependencies = [ ansi_term_0_9_0 atty_0_2_2 bitflags_0_8_2 strsim_0_6_0 term_size_0_3_0 unicode_segmentation_1_2_0 unicode_width_0_1_4 vec_map_0_8_0 ]
       ++ (if lib.lists.any (x: x == "ansi_term") features then [ansi_term_0_9_0] else [])      ++ (if lib.lists.any (x: x == "atty") features then [atty_0_2_2] else [])      ++ (if lib.lists.any (x: x == "strsim") features then [strsim_0_6_0] else [])      ++ (if lib.lists.any (x: x == "term_size") features then [term_size_0_3_0] else []);
@@ -384,6 +617,21 @@ rec {
   unicode_width_0_1_4_features."default".from_clap_2_24_2__default = true;
   vec_map_0_8_0_features."default".from_clap_2_24_2__default = true;
   yaml_rust_0_0_0_features."default".from_clap_2_24_2__default = true;
+  coco_0_1_1 = coco_0_1_1_ rec {
+    dependencies = [ either_1_2_0 scopeguard_0_3_2 ];
+    features = mkFeatures coco_0_1_1_features;
+  };
+  coco_0_1_1_features."".self = true;
+  either_1_2_0_features."default".from_coco_0_1_1__default = true;
+  scopeguard_0_3_2_features."default".from_coco_0_1_1__default = true;
+  color_quant_1_0_0 = color_quant_1_0_0_ rec {};
+  dbus_0_5_4 = dbus_0_5_4_ rec {
+    dependencies = [ libc_0_2_23 libdbus_sys_0_1_1 ];
+    features = mkFeatures dbus_0_5_4_features;
+  };
+  dbus_0_5_4_features."".self = true;
+  libc_0_2_23_features."default".from_dbus_0_5_4__default = true;
+  libdbus_sys_0_1_1_features."default".from_dbus_0_5_4__default = true;
   dlib_0_3_1 = dlib_0_3_1_ rec {
     dependencies = [ libloading_0_3_4 ];
     features = mkFeatures dlib_0_3_1_features;
@@ -391,28 +639,114 @@ rec {
   dlib_0_3_1_features."".self = true;
   libloading_0_3_4_features."default".from_dlib_0_3_1__default = true;
   dtoa_0_4_1 = dtoa_0_4_1_ rec {};
+  either_1_2_0 = either_1_2_0_ rec {
+    features = mkFeatures either_1_2_0_features;
+  };
+  either_1_2_0_features."use_std".self_default = hasDefault either_1_2_0_features;
+  enum_primitive_0_1_1 = enum_primitive_0_1_1_ rec {
+    dependencies = [ num_traits_0_1_37 ];
+  };
+  num_traits_0_1_37_features."default".from_enum_primitive_0_1_1__default = false;
+  error_chain_0_10_0 = error_chain_0_10_0_ rec {
+    dependencies = [];
+    features = mkFeatures error_chain_0_10_0_features;
+  };
+  error_chain_0_10_0_features."backtrace".self_default = hasDefault error_chain_0_10_0_features;
+  error_chain_0_10_0_features."example_generated".self_default = hasDefault error_chain_0_10_0_features;
+  backtrace_0_0_0_features."default".from_error_chain_0_10_0__default = true;
+  flate2_0_2_20 = flate2_0_2_20_ rec {
+    dependencies = [ libc_0_2_23 miniz_sys_0_1_10 ]
+      ++ (if lib.lists.any (x: x == "miniz-sys") features then [miniz_sys_0_1_10] else []);
+    features = mkFeatures flate2_0_2_20_features;
+  };
+  flate2_0_2_20_features."".self = true;
+  flate2_0_2_20_features."miniz-sys".self_default = hasDefault flate2_0_2_20_features;
+  flate2_0_2_20_features."tokio-io".self_tokio = hasFeature (flate2_0_2_20_features."tokio" or {});
+  flate2_0_2_20_features."futures".self_tokio = hasFeature (flate2_0_2_20_features."tokio" or {});
+  flate2_0_2_20_features."libz-sys".self_zlib = hasFeature (flate2_0_2_20_features."zlib" or {});
+  futures_0_0_0_features."default".from_flate2_0_2_20__default = true;
+  libc_0_2_23_features."default".from_flate2_0_2_20__default = true;
+  libz_sys_0_0_0_features."default".from_flate2_0_2_20__default = true;
+  miniz_sys_0_1_10_features."default".from_flate2_0_2_20__default = true;
+  tokio_io_0_0_0_features."default".from_flate2_0_2_20__default = true;
   fs2_0_2_5 = fs2_0_2_5_ rec {
     dependencies = [ kernel32_sys_0_2_2 libc_0_2_23 winapi_0_2_8 ];
   };
   kernel32_sys_0_2_2_features."default".from_fs2_0_2_5__default = true;
   libc_0_2_23_features."default".from_fs2_0_2_5__default = true;
   winapi_0_2_8_features."default".from_fs2_0_2_5__default = true;
+  futures_0_1_16 = futures_0_1_16_ rec {
+    features = mkFeatures futures_0_1_16_features;
+  };
+  futures_0_1_16_features."use_std".self_default = hasDefault futures_0_1_16_features;
+  futures_0_1_16_features."with-deprecated".self_default = hasDefault futures_0_1_16_features;
   gcc_0_3_50 = gcc_0_3_50_ rec {
     dependencies = [];
     features = mkFeatures gcc_0_3_50_features;
   };
   gcc_0_3_50_features."rayon".self_parallel = hasFeature (gcc_0_3_50_features."parallel" or {});
   rayon_0_0_0_features."default".from_gcc_0_3_50__default = true;
+  gif_0_9_2 = gif_0_9_2_ rec {
+    dependencies = [ color_quant_1_0_0 lzw_0_10_0 ];
+    features = mkFeatures gif_0_9_2_features;
+  };
+  gif_0_9_2_features."libc".self_c_api = hasFeature (gif_0_9_2_features."c_api" or {});
+  gif_0_9_2_features."raii_no_panic".self_default = hasDefault gif_0_9_2_features;
+  color_quant_1_0_0_features."default".from_gif_0_9_2__default = true;
+  libc_0_0_0_features."default".from_gif_0_9_2__default = true;
+  lzw_0_10_0_features."default".from_gif_0_9_2__default = true;
+  glob_0_2_11 = glob_0_2_11_ rec {};
+  image_0_10_4 = image_0_10_4_ rec {
+    dependencies = [ byteorder_0_5_3 enum_primitive_0_1_1 gif_0_9_2 glob_0_2_11 jpeg_decoder_0_1_13 num_iter_0_1_34 num_rational_0_1_39 num_traits_0_1_37 png_0_5_2 scoped_threadpool_0_1_8 ]
+      ++ (if lib.lists.any (x: x == "gif") features then [gif_0_9_2] else [])      ++ (if lib.lists.any (x: x == "jpeg-decoder") features then [jpeg_decoder_0_1_13] else [])      ++ (if lib.lists.any (x: x == "png") features then [png_0_5_2] else [])      ++ (if lib.lists.any (x: x == "scoped_threadpool") features then [scoped_threadpool_0_1_8] else []);
+    features = mkFeatures image_0_10_4_features;
+  };
+  image_0_10_4_features."".self = true;
+  image_0_10_4_features."gif_codec".self_default = hasDefault image_0_10_4_features;
+  image_0_10_4_features."jpeg".self_default = hasDefault image_0_10_4_features;
+  image_0_10_4_features."ico".self_default = hasDefault image_0_10_4_features;
+  image_0_10_4_features."png_codec".self_default = hasDefault image_0_10_4_features;
+  image_0_10_4_features."ppm".self_default = hasDefault image_0_10_4_features;
+  image_0_10_4_features."tga".self_default = hasDefault image_0_10_4_features;
+  image_0_10_4_features."tiff".self_default = hasDefault image_0_10_4_features;
+  image_0_10_4_features."webp".self_default = hasDefault image_0_10_4_features;
+  image_0_10_4_features."bmp".self_default = hasDefault image_0_10_4_features;
+  image_0_10_4_features."hdr".self_default = hasDefault image_0_10_4_features;
+  image_0_10_4_features."gif".self_gif_codec = hasFeature (image_0_10_4_features."gif_codec" or {});
+  image_0_10_4_features."scoped_threadpool".self_hdr = hasFeature (image_0_10_4_features."hdr" or {});
+  image_0_10_4_features."bmp".self_ico = hasFeature (image_0_10_4_features."ico" or {});
+  image_0_10_4_features."png_codec".self_ico = hasFeature (image_0_10_4_features."ico" or {});
+  image_0_10_4_features."jpeg-decoder".self_jpeg = hasFeature (image_0_10_4_features."jpeg" or {});
+  image_0_10_4_features."png".self_png_codec = hasFeature (image_0_10_4_features."png_codec" or {});
+  byteorder_0_5_3_features."default".from_image_0_10_4__default = true;
+  enum_primitive_0_1_1_features."default".from_image_0_10_4__default = true;
+  gif_0_9_2_features."default".from_image_0_10_4__default = true;
+  glob_0_2_11_features."default".from_image_0_10_4__default = true;
+  jpeg_decoder_0_1_13_features."default".from_image_0_10_4__default = true;
+  num_iter_0_1_34_features."default".from_image_0_10_4__default = true;
+  num_rational_0_1_39_features."default".from_image_0_10_4__default = true;
+  num_traits_0_1_37_features."default".from_image_0_10_4__default = true;
+  png_0_5_2_features."default".from_image_0_10_4__default = true;
+  scoped_threadpool_0_1_8_features."default".from_image_0_10_4__default = true;
+  inflate_0_1_1 = inflate_0_1_1_ rec {
+    features = mkFeatures inflate_0_1_1_features;
+  };
+  inflate_0_1_1_features."".self = true;
   itoa_0_3_1 = itoa_0_3_1_ rec {};
+  jpeg_decoder_0_1_13 = jpeg_decoder_0_1_13_ rec {
+    dependencies = [ byteorder_1_1_0 rayon_0_8_2 ]
+      ++ (if lib.lists.any (x: x == "rayon") features then [rayon_0_8_2] else []);
+    features = mkFeatures jpeg_decoder_0_1_13_features;
+  };
+  jpeg_decoder_0_1_13_features."".self = true;
+  jpeg_decoder_0_1_13_features."rayon".self_default = hasDefault jpeg_decoder_0_1_13_features;
+  byteorder_1_1_0_features."default".from_jpeg_decoder_0_1_13__default = true;
+  rayon_0_8_2_features."default".from_jpeg_decoder_0_1_13__default = true;
   kernel32_sys_0_2_2 = kernel32_sys_0_2_2_ rec {
     dependencies = [ winapi_0_2_8 ];
     buildDependencies = [ winapi_build_0_1_1 ];
   };
   winapi_0_2_8_features."default".from_kernel32_sys_0_2_2__default = true;
-  lazy_static_0_1_16 = lazy_static_0_1_16_ rec {
-    features = mkFeatures lazy_static_0_1_16_features;
-  };
-  lazy_static_0_1_16_features."".self = true;
   lazy_static_0_2_8 = lazy_static_0_2_8_ rec {
     dependencies = [];
     features = mkFeatures lazy_static_0_2_8_features;
@@ -424,6 +758,8 @@ rec {
     features = mkFeatures libc_0_2_23_features;
   };
   libc_0_2_23_features."use_std".self_default = hasDefault libc_0_2_23_features;
+  libdbus_sys_0_1_1 = libdbus_sys_0_1_1_ rec {
+    buildDependencies = [ metadeps_1_1_2 ];};
   libloading_0_3_4 = libloading_0_3_4_ rec {
     dependencies = [ lazy_static_0_2_8 ]
       ++ (if kernel == "windows" then [ kernel32_sys_0_2_2 winapi_0_2_8 ] else []);
@@ -432,6 +768,10 @@ rec {
   lazy_static_0_2_8_features."default".from_libloading_0_3_4__default = true;
   kernel32_sys_0_2_2_features."default".from_libloading_0_3_4__default = true;
   winapi_0_2_8_features."default".from_libloading_0_3_4__default = true;
+  lzw_0_10_0 = lzw_0_10_0_ rec {
+    features = mkFeatures lzw_0_10_0_features;
+  };
+  lzw_0_10_0_features."raii_no_panic".self_default = hasDefault lzw_0_10_0_features;
   memmap_0_4_0 = memmap_0_4_0_ rec {
     dependencies = [ fs2_0_2_5 kernel32_sys_0_2_2 libc_0_2_23 winapi_0_2_8 ];
   };
@@ -439,7 +779,58 @@ rec {
   kernel32_sys_0_2_2_features."default".from_memmap_0_4_0__default = true;
   libc_0_2_23_features."default".from_memmap_0_4_0__default = true;
   winapi_0_2_8_features."default".from_memmap_0_4_0__default = true;
+  metadeps_1_1_2 = metadeps_1_1_2_ rec {
+    dependencies = [ error_chain_0_10_0 pkg_config_0_3_9 toml_0_2_1 ];
+  };
+  error_chain_0_10_0_features."default".from_metadeps_1_1_2__default = false;
+  pkg_config_0_3_9_features."default".from_metadeps_1_1_2__default = true;
+  toml_0_2_1_features."default".from_metadeps_1_1_2__default = false;
+  miniz_sys_0_1_10 = miniz_sys_0_1_10_ rec {
+    dependencies = [ libc_0_2_23 ];
+    buildDependencies = [ cc_1_0_0 ];
+  };
+  libc_0_2_23_features."default".from_miniz_sys_0_1_10__default = true;
+  num_bigint_0_1_40 = num_bigint_0_1_40_ rec {
+    dependencies = [ num_integer_0_1_35 num_traits_0_1_37 rand_0_3_15 rustc_serialize_0_3_24 ]
+      ++ (if lib.lists.any (x: x == "rand") features then [rand_0_3_15] else [])      ++ (if lib.lists.any (x: x == "rustc-serialize") features then [rustc_serialize_0_3_24] else []);
+    features = mkFeatures num_bigint_0_1_40_features;
+  };
+  num_bigint_0_1_40_features."".self = true;
+  num_bigint_0_1_40_features."rand".self_default = hasDefault num_bigint_0_1_40_features;
+  num_bigint_0_1_40_features."rustc-serialize".self_default = hasDefault num_bigint_0_1_40_features;
+  num_integer_0_1_35_features."default".from_num_bigint_0_1_40__default = true;
+  num_traits_0_1_37_features."default".from_num_bigint_0_1_40__default = true;
+  rand_0_3_15_features."default".from_num_bigint_0_1_40__default = true;
+  rustc_serialize_0_3_24_features."default".from_num_bigint_0_1_40__default = true;
+  serde_0_0_0_features."default".from_num_bigint_0_1_40__default = true;
+  num_integer_0_1_35 = num_integer_0_1_35_ rec {
+    dependencies = [ num_traits_0_1_37 ];
+  };
+  num_traits_0_1_37_features."default".from_num_integer_0_1_35__default = true;
+  num_iter_0_1_34 = num_iter_0_1_34_ rec {
+    dependencies = [ num_integer_0_1_35 num_traits_0_1_37 ];
+  };
+  num_integer_0_1_35_features."default".from_num_iter_0_1_34__default = true;
+  num_traits_0_1_37_features."default".from_num_iter_0_1_34__default = true;
+  num_rational_0_1_39 = num_rational_0_1_39_ rec {
+    dependencies = [ num_bigint_0_1_40 num_integer_0_1_35 num_traits_0_1_37 rustc_serialize_0_3_24 ]
+      ++ (if lib.lists.any (x: x == "num-bigint") features then [num_bigint_0_1_40] else [])      ++ (if lib.lists.any (x: x == "rustc-serialize") features then [rustc_serialize_0_3_24] else []);
+    features = mkFeatures num_rational_0_1_39_features;
+  };
+  num_rational_0_1_39_features."".self = true;
+  num_rational_0_1_39_features."num-bigint".self_bigint = hasFeature (num_rational_0_1_39_features."bigint" or {});
+  num_rational_0_1_39_features."bigint".self_default = hasDefault num_rational_0_1_39_features;
+  num_rational_0_1_39_features."rustc-serialize".self_default = hasDefault num_rational_0_1_39_features;
+  num_bigint_0_1_40_features."default".from_num_rational_0_1_39__default = true;
+  num_integer_0_1_35_features."default".from_num_rational_0_1_39__default = true;
+  num_traits_0_1_37_features."default".from_num_rational_0_1_39__default = true;
+  rustc_serialize_0_3_24_features."default".from_num_rational_0_1_39__default = true;
+  serde_0_0_0_features."default".from_num_rational_0_1_39__default = true;
   num_traits_0_1_37 = num_traits_0_1_37_ rec {};
+  num_cpus_1_6_2 = num_cpus_1_6_2_ rec {
+    dependencies = [ libc_0_2_23 ];
+  };
+  libc_0_2_23_features."default".from_num_cpus_1_6_2__default = true;
   phf_0_7_21 = phf_0_7_21_ rec {
     dependencies = [ phf_shared_0_7_21 ];
     features = mkFeatures phf_0_7_21_features;
@@ -465,14 +856,49 @@ rec {
   phf_shared_0_7_21_features."".self = true;
   siphasher_0_2_2_features."default".from_phf_shared_0_7_21__default = true;
   unicase_0_0_0_features."default".from_phf_shared_0_7_21__default = true;
+  pkg_config_0_3_9 = pkg_config_0_3_9_ rec {};
+  png_0_5_2 = png_0_5_2_ rec {
+    dependencies = [ bitflags_0_7_0 flate2_0_2_20 inflate_0_1_1 num_iter_0_1_34 ]
+      ++ (if lib.lists.any (x: x == "flate2") features then [flate2_0_2_20] else []);
+    features = mkFeatures png_0_5_2_features;
+  };
+  png_0_5_2_features."".self = true;
+  png_0_5_2_features."png-encoding".self_default = hasDefault png_0_5_2_features;
+  png_0_5_2_features."flate2".self_png-encoding = hasFeature (png_0_5_2_features."png-encoding" or {});
+  bitflags_0_7_0_features."default".from_png_0_5_2__default = true;
+  flate2_0_2_20_features."default".from_png_0_5_2__default = true;
+  inflate_0_1_1_features."default".from_png_0_5_2__default = true;
+  num_iter_0_1_34_features."default".from_png_0_5_2__default = true;
   rand_0_3_15 = rand_0_3_15_ rec {
     dependencies = [ libc_0_2_23 ];
   };
   libc_0_2_23_features."default".from_rand_0_3_15__default = true;
+  rayon_0_8_2 = rayon_0_8_2_ rec {
+    dependencies = [ rayon_core_1_2_1 ];
+  };
+  rayon_core_1_2_1_features."default".from_rayon_0_8_2__default = true;
+  rayon_core_1_2_1 = rayon_core_1_2_1_ rec {
+    dependencies = [ coco_0_1_1 futures_0_1_16 lazy_static_0_2_8 libc_0_2_23 num_cpus_1_6_2 rand_0_3_15 ];
+  };
+  coco_0_1_1_features."default".from_rayon_core_1_2_1__default = true;
+  futures_0_1_16_features."default".from_rayon_core_1_2_1__default = true;
+  lazy_static_0_2_8_features."default".from_rayon_core_1_2_1__default = true;
+  libc_0_2_23_features."default".from_rayon_core_1_2_1__default = true;
+  num_cpus_1_6_2_features."default".from_rayon_core_1_2_1__default = true;
+  rand_0_3_15_features."default".from_rayon_core_1_2_1__default = true;
+  rustc_serialize_0_3_24 = rustc_serialize_0_3_24_ rec {};
   rustc_version_0_1_7 = rustc_version_0_1_7_ rec {
     dependencies = [ semver_0_1_20 ];
   };
   semver_0_1_20_features."default".from_rustc_version_0_1_7__default = true;
+  scoped_threadpool_0_1_8 = scoped_threadpool_0_1_8_ rec {
+    features = mkFeatures scoped_threadpool_0_1_8_features;
+  };
+  scoped_threadpool_0_1_8_features."".self = true;
+  scopeguard_0_3_2 = scopeguard_0_3_2_ rec {
+    features = mkFeatures scopeguard_0_3_2_features;
+  };
+  scopeguard_0_3_2_features."use_std".self_default = hasDefault scopeguard_0_3_2_features;
   semver_0_1_20 = semver_0_1_20_ rec {};
   serde_0_9_15 = serde_0_9_15_ rec {
     dependencies = [];
@@ -535,6 +961,12 @@ rec {
   libc_0_2_23_features."default".from_term_size_0_3_0__default = true;
   kernel32_sys_0_2_2_features."default".from_term_size_0_3_0__default = true;
   winapi_0_2_8_features."default".from_term_size_0_3_0__default = true;
+  toml_0_2_1 = toml_0_2_1_ rec {
+    dependencies = [];
+  };
+  toml_0_2_1_features."rustc-serialize".self_default = hasDefault toml_0_2_1_features;
+  rustc_serialize_0_0_0_features."default".from_toml_0_2_1__default = true;
+  serde_0_0_0_features."default".from_toml_0_2_1__default = true;
   unicode_segmentation_1_2_0 = unicode_segmentation_1_2_0_ rec {
     features = mkFeatures unicode_segmentation_1_2_0_features;
   };
@@ -551,6 +983,15 @@ rec {
   vec_map_0_8_0_features."serde_derive".self_eders = hasFeature (vec_map_0_8_0_features."eders" or {});
   serde_0_0_0_features."default".from_vec_map_0_8_0__default = true;
   serde_derive_0_0_0_features."default".from_vec_map_0_8_0__default = true;
+  way_cooler_client_helpers_0_1_0 = way_cooler_client_helpers_0_1_0_ rec {
+    dependencies = [ wayland_client_0_9_6 wayland_sys_0_9_6 ];
+  };
+  wayland_client_0_9_6_features."cursor".from_way_cooler_client_helpers_0_1_0 = true;
+  wayland_client_0_9_6_features."dlopen".from_way_cooler_client_helpers_0_1_0 = true;
+  wayland_client_0_9_6_features."default".from_way_cooler_client_helpers_0_1_0__default = true;
+  wayland_sys_0_9_6_features."client".from_way_cooler_client_helpers_0_1_0 = true;
+  wayland_sys_0_9_6_features."dlopen".from_way_cooler_client_helpers_0_1_0 = true;
+  wayland_sys_0_9_6_features."default".from_way_cooler_client_helpers_0_1_0__default = true;
   wayland_client_0_9_6 = wayland_client_0_9_6_ rec {
     dependencies = [ bitflags_0_7_0 libc_0_2_23 wayland_sys_0_9_6 ];
     buildDependencies = [ wayland_scanner_0_9_6 ];
@@ -577,18 +1018,6 @@ rec {
     dependencies = [ xml_rs_0_3_6 ];
   };
   xml_rs_0_3_6_features."default".from_wayland_scanner_0_9_6__default = true;
-  wayland_sys_0_6_0 = wayland_sys_0_6_0_ rec {
-    dependencies = [ dlib_0_3_1 lazy_static_0_1_16 ]
-      ++ (if lib.lists.any (x: x == "lazy_static") features then [lazy_static_0_1_16] else []);
-    features = mkFeatures wayland_sys_0_6_0_features;
-  };
-  wayland_sys_0_6_0_features."".self = true;
-  wayland_sys_0_6_0_features."lazy_static".self_dlopen = hasFeature (wayland_sys_0_6_0_features."dlopen" or {});
-  wayland_sys_0_6_0_features."libc".self_server = hasFeature (wayland_sys_0_6_0_features."server" or {});
-  dlib_0_3_1_features."dlopen".from_wayland_sys_0_6_0__dlopen = hasFeature (wayland_sys_0_6_0_features."dlopen" or {});
-  dlib_0_3_1_features."default".from_wayland_sys_0_6_0__default = true;
-  lazy_static_0_1_16_features."default".from_wayland_sys_0_6_0__default = true;
-  libc_0_0_0_features."default".from_wayland_sys_0_6_0__default = true;
   wayland_sys_0_9_6 = wayland_sys_0_9_6_ rec {
     dependencies = [ dlib_0_3_1 lazy_static_0_2_8 ]
       ++ (if lib.lists.any (x: x == "lazy_static") features then [lazy_static_0_2_8] else []);
@@ -601,21 +1030,25 @@ rec {
   dlib_0_3_1_features."default".from_wayland_sys_0_9_6__default = true;
   lazy_static_0_2_8_features."default".from_wayland_sys_0_9_6__default = true;
   libc_0_0_0_features."default".from_wayland_sys_0_9_6__default = true;
-  wc_lock_0_1_0 = wc_lock_0_1_0_ rec {
-    dependencies = [ byteorder_0_5_3 clap_2_24_2 libc_0_2_23 tempfile_2_1_5 wayland_client_0_9_6 wayland_kbd_0_9_0 wayland_sys_0_6_0 ];
-    buildDependencies = [ gcc_0_3_50 ];
-  };
-  byteorder_0_5_3_features."default".from_wc_lock_0_1_0__default = true;
-  clap_2_24_2_features."default".from_wc_lock_0_1_0__default = true;
-  libc_0_2_23_features."default".from_wc_lock_0_1_0__default = true;
-  tempfile_2_1_5_features."default".from_wc_lock_0_1_0__default = true;
-  wayland_client_0_9_6_features."cursor".from_wc_lock_0_1_0 = true;
-  wayland_client_0_9_6_features."dlopen".from_wc_lock_0_1_0 = true;
-  wayland_client_0_9_6_features."default".from_wc_lock_0_1_0__default = true;
-  wayland_kbd_0_9_0_features."default".from_wc_lock_0_1_0__default = true;
-  wayland_sys_0_6_0_features."client".from_wc_lock_0_1_0 = true;
-  wayland_sys_0_6_0_features."dlopen".from_wc_lock_0_1_0 = true;
-  wayland_sys_0_6_0_features."default".from_wc_lock_0_1_0__default = true;
+  wc_lock_0_2_1 = wc_lock_0_2_1_ rec {
+    dependencies = [ byteorder_0_5_3 clap_2_24_2 dbus_0_5_4 image_0_10_4 libc_0_2_23 rand_0_3_15 tempfile_2_1_5 way_cooler_client_helpers_0_1_0 wayland_client_0_9_6 wayland_kbd_0_9_0 wayland_sys_0_9_6 ];
+    buildDependencies = [ gcc_0_3_50 wayland_scanner_0_9_6 ];
+  };
+  byteorder_0_5_3_features."default".from_wc_lock_0_2_1__default = true;
+  clap_2_24_2_features."default".from_wc_lock_0_2_1__default = true;
+  dbus_0_5_4_features."default".from_wc_lock_0_2_1__default = true;
+  image_0_10_4_features."default".from_wc_lock_0_2_1__default = true;
+  libc_0_2_23_features."default".from_wc_lock_0_2_1__default = true;
+  rand_0_3_15_features."default".from_wc_lock_0_2_1__default = true;
+  tempfile_2_1_5_features."default".from_wc_lock_0_2_1__default = true;
+  way_cooler_client_helpers_0_1_0_features."default".from_wc_lock_0_2_1__default = true;
+  wayland_client_0_9_6_features."cursor".from_wc_lock_0_2_1 = true;
+  wayland_client_0_9_6_features."dlopen".from_wc_lock_0_2_1 = true;
+  wayland_client_0_9_6_features."default".from_wc_lock_0_2_1__default = true;
+  wayland_kbd_0_9_0_features."default".from_wc_lock_0_2_1__default = true;
+  wayland_sys_0_9_6_features."client".from_wc_lock_0_2_1 = true;
+  wayland_sys_0_9_6_features."dlopen".from_wc_lock_0_2_1 = true;
+  wayland_sys_0_9_6_features."default".from_wc_lock_0_2_1__default = true;
   winapi_0_2_8 = winapi_0_2_8_ rec {};
   winapi_build_0_1_1 = winapi_build_0_1_1_ rec {};
   xml_rs_0_3_6 = xml_rs_0_3_6_ rec {
