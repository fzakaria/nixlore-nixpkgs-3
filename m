From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rubyPackages: fix or mark broken gems for ruby 4.1
Date: Wed, 21 Oct 2026 12:10:41 +0000
Message-ID: <576805.patch.836966469cd4@nixpkgs.nixlore.dev>
In-Reply-To: <576805@nixpkgs.nixlore.dev>
References: <576805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576805/commits/836966469cd47ecf3b0e74b5edb54ebecb838725
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/gem-config/default.nix       | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 7a8e3b8f6a5f..143a707df280 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -278,6 +278,11 @@ in
     dependencies = [ "cocoapods" ];
   };
 
+  commonmarker = attrs: {
+    # Uses untyped Data_Wrap_Struct/Data_Get_Struct removed in Ruby 4.1
+    meta.broken = lib.versionAtLeast (toString attrs.ruby.version) "4.1";
+  };
+
   curb = attrs: {
     dontBuild = false;
     # Fixes reproducibility
@@ -319,6 +324,11 @@ in
 
   digest-sha3 = attrs: {
     hardeningDisable = [ "format" ];
+    dontBuild = false;
+    postPatch = ''
+      substituteInPlace ext/digest/sha3.c \
+        --replace-fail 'Data_Wrap_Struct(0, 0, 0, (void *)&sha3)' 'rb_digest_make_metadata(&sha3)'
+    '';
   };
 
   rdiscount = attrs: {
@@ -418,11 +428,20 @@ in
 
   do_sqlite3 = attrs: {
     buildInputs = [ sqlite ];
+    # Uses untyped Data_Wrap_Struct/Data_Get_Struct removed in Ruby 4.1
+    meta.broken = lib.versionAtLeast (toString attrs.ruby.version) "4.1";
   };
 
   eventmachine = attrs: {
     dontBuild = false;
     buildInputs = [ openssl ];
+    patches = [
+      # Migrate fastfilereader to the TypedData API for Ruby 4.1 compatibility
+      (fetchpatch {
+        url = "https://github.com/eventmachine/eventmachine/commit/79f05e4c2853167c4f70fe39c1a9555ff04cf5f1.patch?full_index=1";
+        hash = "sha256-4GX0Cf0mqEHavPvxgA2qVWptSbR1Sd27Npua8SnFJWE=";
+      })
+    ];
     postPatch = ''
       substituteInPlace ext/em.cpp \
         --replace 'if (bind (' 'if (::bind ('
@@ -503,6 +522,11 @@ in
     ];
   };
 
+  github-pages = attrs: {
+    # Depends on commonmarker, which is broken on Ruby 4.1
+    meta.broken = lib.versionAtLeast (toString attrs.ruby.version) "4.1";
+  };
+
   github-pages-health-check = attrs: {
     buildInputs = [ bashNonInteractive ];
   };
@@ -716,6 +740,8 @@ in
       "-Wno-error=incompatible-pointer-types"
       "-Wno-error=int-conversion"
     ];
+    # Uses untyped Data_Make_Struct and OBJ_TAINT* removed in Ruby 4.1
+    meta.broken = lib.versionAtLeast (toString attrs.ruby.version) "4.1";
   };
 
   httpclient = attrs: {
@@ -729,6 +755,18 @@ in
   };
 
   iconv = attrs: {
+    dontBuild = false;
+    patches = [
+      # Support building with Ruby 4.1 (TypedData and OBJ_INFECT)
+      (fetchpatch {
+        url = "https://github.com/ruby/iconv/commit/192b8393d54845307d1dc1ad344920db28df9edb.patch?full_index=1";
+        hash = "sha256-eTWRQoEXoh24UxIHEhLTpRheZVbeDt68isAaq+jZkIw=";
+      })
+      (fetchpatch {
+        url = "https://github.com/ruby/iconv/commit/e98dfb73d8cb6b2601d47204d680c732cd743fe4.patch?full_index=1";
+        hash = "sha256-nlHf0SGrzPUmo12LiWm7gaCITYjh5bs9oNPgu6Tlg7M=";
+      })
+    ];
     buildFlags = lib.optionals stdenv.hostPlatform.isDarwin [
       "--with-iconv-dir=${lib.getLib libiconv}"
       "--with-iconv-include=${lib.getDev libiconv}/include"
@@ -756,8 +794,15 @@ in
     '';
   };
 
+  jekyll-commonmark = attrs: {
+    # Depends on commonmarker, which is broken on Ruby 4.1
+    meta.broken = lib.versionAtLeast (toString attrs.ruby.version) "4.1";
+  };
+
   jekyll-commonmark-ghpages = attrs: {
     buildInputs = [ bashNonInteractive ];
+    # Depends on commonmarker, which is broken on Ruby 4.1
+    meta.broken = lib.versionAtLeast (toString attrs.ruby.version) "4.1";
   };
 
   jekyll-favicon = attrs: {
@@ -1048,6 +1093,8 @@ in
 
   pcaprub = attrs: {
     buildInputs = [ libpcap ];
+    # Uses untyped Data_Make_Struct/Data_Get_Struct removed in Ruby 4.1
+    meta.broken = lib.versionAtLeast (toString attrs.ruby.version) "4.1";
   };
 
   pg = attrs: {
@@ -1172,6 +1219,15 @@ in
   };
 
   ruby-libvirt = attrs: {
+    dontBuild = false;
+    patches = [
+      # Migrate to TypedData API for Ruby 4.1 compatibility
+      # https://gitlab.com/libvirt/libvirt-ruby/-/merge_requests/53
+      (fetchpatch {
+        url = "https://gitlab.com/libvirt/libvirt-ruby/-/commit/37f71e2d6a8e636100e142e1d8501b53efdf945d.patch";
+        hash = "sha256-zqiNX9l7mBJNaUweiq/hLJSx2VQ9GX+X/Uno+BLIgo8=";
+      })
+    ];
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ libvirt ];
     buildFlags = [
@@ -1183,6 +1239,8 @@ in
   ruby-lxc = attrs: {
     buildInputs = [ lxc ];
     env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+    # Uses untyped Data_Make_Struct/Data_Get_Struct removed in Ruby 4.1
+    meta.broken = lib.versionAtLeast (toString attrs.ruby.version) "4.1";
   };
 
   ruby-terminfo = attrs: {
@@ -1198,6 +1256,8 @@ in
         --replace 'rubyio.h' 'ruby/io.h' \
         --replace 'rb_cData' 'rb_cObject'
     '';
+    # Uses untyped Data_Wrap_Struct/RDATA removed in Ruby 4.1
+    meta.broken = lib.versionAtLeast (toString attrs.ruby.version) "4.1";
   };
 
   ruby-vips = attrs: {
@@ -1352,6 +1412,16 @@ in
   };
 
   taglib-ruby = attrs: {
+    dontBuild = false;
+    patches = [
+      # Regenerate SWIG wrappers with SWIG 4.5.1 for Ruby 4.1 TypedData compatibility
+      # https://github.com/robinst/taglib-ruby/pull/158
+      (fetchpatch {
+        url = "https://github.com/robinst/taglib-ruby/commit/c2cd6e60f597055470f0cf289c0f1d9333bdaee8.patch?full_index=1";
+        excludes = [ ".github/*" ];
+        hash = "sha256-17ILc9Fhq6A+AiZRGhHHBaa2j8p1C9pzKW2HPSKr77s=";
+      })
+    ];
     buildInputs = [ taglib ];
   };
 
@@ -1415,6 +1485,8 @@ in
     buildInputs = [
       libossp_uuid
     ];
+    # Uses untyped Data_Wrap_Struct/Data_Get_Struct removed in Ruby 4.1
+    meta.broken = lib.versionAtLeast (toString attrs.ruby.version) "4.1";
   };
 
   whois = attrs: {
@@ -1452,5 +1524,7 @@ in
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
     # avoid failing on strchr discarding const
     env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=discarded-qualifiers";
+    # Uses untyped Data_Wrap_Struct/Data_Make_Struct/Data_Get_Struct removed in Ruby 4.1
+    meta.broken = lib.versionAtLeast (toString attrs.ruby.version) "4.1";
   };
 }
