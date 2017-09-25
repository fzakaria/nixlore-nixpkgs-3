From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xf86-input-cmt: init at 2017-02-27
Date: Mon, 25 Sep 2017 21:41:40 +0000
Message-ID: <29788.patch.0c6460e0f7ca@nixpkgs.nixlore.dev>
In-Reply-To: <29788@nixpkgs.nixlore.dev>
References: <29788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29788/commits/0c6460e0f7cab2c3a29bf4d232bbe5d21648a40e
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/default.nix   | 17 +++++++++++++++++
 pkgs/servers/x11/xorg/overrides.nix |  5 +++++
 2 files changed, 22 insertions(+)

diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 7c052d8ef49f..be99a12940ef 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -1570,6 +1570,23 @@ let
     meta.platforms = stdenv.lib.platforms.unix;
   }) // {inherit ;};
 
+  xf86inputcmt = (stdenv.mkDerivation "xf86inputcmt" {
+    name = "xf86-input-cmt-2017-02-27";
+
+    buildInputs = [ pkgconfig inputproto xorgserver ];
+
+    src = fetchFromGitHub {
+      owner = "GalliumOS";
+      repo = "xf86-input-cmt";
+      rev = "543063720fc9520f615332eaf8b10b53ff3fdb90";
+      sha256 = "17k3ah8l17p0ra93xrd7pf5a9sdhgd7ca8cg2q8qd31hjmi7x21h";
+    };
+
+    preConfigure = ''
+      substituteInPlace include/Makefile.in --replace '$(sdkdir)' $out/include/xorg/
+    '';
+  }) {inherit inputproto xorgserver ;};
+  
   xf86inputevdev = (mkDerivation "xf86inputevdev" {
     name = "xf86-input-evdev-2.10.5";
     builder = ./builder.sh;
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 2f2270d536d2..0fdd029c9e34 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -300,6 +300,11 @@ in
     outputs = [ "out" "dev" ]; # mainly to get rid of propagating others
   };
 
+  xf86inputcmt = attrs: attrs // {
+    buildInputs = attrs.buildInputs ++ [ args.libevdevc args.libgestures args.utilmacros ];
+    installFlags = "sdkdir=\${out}/include/xorg";    
+  };
+
   xf86inputevdev = attrs: attrs // {
     outputs = [ "out" "dev" ]; # to get rid of xorgserver.dev; man is tiny
     preBuild = "sed -e '/motion_history_proc/d; /history_size/d;' -i src/*.c";
