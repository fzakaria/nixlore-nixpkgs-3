From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riemann-dash: 0.2.14 -> 0.2.14-unstable-2026-04-05
Date: Tue, 15 Dec 2026 06:03:30 +0000
Message-ID: <602646.patch.18dd2d3e9e33@nixpkgs.nixlore.dev>
In-Reply-To: <602646@nixpkgs.nixlore.dev>
References: <602646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602646/commits/18dd2d3e9e338333bd6e70daaa73a7a40d2f148d
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #351833
Assisted-by: Google Gemini 4
---
 pkgs/by-name/ri/riemann-dash/Gemfile      |   4 +-
 pkgs/by-name/ri/riemann-dash/Gemfile.lock |  82 ++++++++-------
 pkgs/by-name/ri/riemann-dash/gemset.nix   | 123 ++++++++++++++++++----
 pkgs/by-name/ri/riemann-dash/package.nix  |  12 ++-
 4 files changed, 160 insertions(+), 61 deletions(-)

diff --git a/pkgs/by-name/ri/riemann-dash/Gemfile b/pkgs/by-name/ri/riemann-dash/Gemfile
index 9abae119ca87..3c72162b5467 100644
--- a/pkgs/by-name/ri/riemann-dash/Gemfile
+++ b/pkgs/by-name/ri/riemann-dash/Gemfile
@@ -1,3 +1,5 @@
 source 'https://rubygems.org'
 
-gem "riemann-dash", "0.2.14"
+gem 'riemann-dash', git: 'https://github.com/riemann/riemann-dash', branch: 'main'
+gem 'puma'
+gem 'rackup'
diff --git a/pkgs/by-name/ri/riemann-dash/Gemfile.lock b/pkgs/by-name/ri/riemann-dash/Gemfile.lock
index 51c45911462e..415ff7bac0c1 100644
--- a/pkgs/by-name/ri/riemann-dash/Gemfile.lock
+++ b/pkgs/by-name/ri/riemann-dash/Gemfile.lock
@@ -1,58 +1,62 @@
+GIT
+  remote: https://github.com/riemann/riemann-dash
+  revision: 82ff64f071c373c93090e9fdf46568757f9c2982
+  branch: main
+  specs:
+    riemann-dash (0.2.14)
+      erubi (~> 1.9.0)
+      multi_json (= 1.3.6)
+      sass (>= 3.1.14)
+      sinatra (>= 4.0.0)
+      webrick
+
 GEM
   remote: https://rubygems.org/
   specs:
-    erubis (2.7.0)
-    ffi (1.17.1)
-    ffi (1.17.1-aarch64-linux-gnu)
-    ffi (1.17.1-aarch64-linux-musl)
-    ffi (1.17.1-arm-linux-gnu)
-    ffi (1.17.1-arm-linux-musl)
-    ffi (1.17.1-arm64-darwin)
-    ffi (1.17.1-x86-linux-gnu)
-    ffi (1.17.1-x86-linux-musl)
-    ffi (1.17.1-x86_64-darwin)
-    ffi (1.17.1-x86_64-linux-gnu)
-    ffi (1.17.1-x86_64-linux-musl)
+    base64 (0.3.0)
+    erubi (1.9.0)
+    ffi (1.17.4)
+    logger (1.7.0)
     multi_json (1.3.6)
-    rack (1.6.13)
-    rack-protection (1.5.5)
-      rack
+    mustermann (3.1.1)
+    nio4r (2.7.5)
+    puma (8.2.0)
+      nio4r (~> 2.0)
+    rack (3.2.9)
+    rack-protection (4.2.2)
+      base64 (>= 0.1.0)
+      logger (>= 1.6.0)
+      rack (>= 3.0.0, < 4)
+    rack-session (2.1.2)
+      base64 (>= 0.1.0)
+      rack (>= 3.0.0)
+    rackup (2.3.1)
+      rack (>= 3)
     rb-fsevent (0.11.2)
     rb-inotify (0.11.1)
       ffi (~> 1.0)
-    riemann-dash (0.2.14)
-      erubis (>= 2.7.0)
-      multi_json (= 1.3.6)
-      sass (>= 3.1.14)
-      sinatra (~> 1.4.5)
-      webrick (~> 1.3.1)
     sass (3.7.4)
       sass-listen (~> 4.0.0)
     sass-listen (4.0.0)
       rb-fsevent (~> 0.9, >= 0.9.4)
       rb-inotify (~> 0.9, >= 0.9.7)
-    sinatra (1.4.8)
-      rack (~> 1.5)
-      rack-protection (~> 1.4)
-      tilt (>= 1.3, < 3)
-    tilt (2.6.0)
-    webrick (1.3.1)
+    sinatra (4.2.2)
+      logger (>= 1.6.0)
+      mustermann (~> 3.0)
+      rack (>= 3.0.0, < 4)
+      rack-protection (= 4.2.2)
+      rack-session (>= 2.0.0, < 3)
+      tilt (~> 2.0)
+    tilt (2.10.0)
+    webrick (1.9.2)
 
 PLATFORMS
-  aarch64-linux-gnu
-  aarch64-linux-musl
-  arm-linux-gnu
-  arm-linux-musl
-  arm64-darwin
   ruby
-  x86-linux-gnu
-  x86-linux-musl
-  x86_64-darwin
-  x86_64-linux-gnu
-  x86_64-linux-musl
 
 DEPENDENCIES
-  riemann-dash (= 0.2.14)
+  puma
+  rackup
+  riemann-dash!
 
 BUNDLED WITH
-   2.6.2
+   2.7.2
diff --git a/pkgs/by-name/ri/riemann-dash/gemset.nix b/pkgs/by-name/ri/riemann-dash/gemset.nix
index 65246bba7ef2..d2f048c546b1 100644
--- a/pkgs/by-name/ri/riemann-dash/gemset.nix
+++ b/pkgs/by-name/ri/riemann-dash/gemset.nix
@@ -1,23 +1,43 @@
 {
-  erubis = {
+  base64 = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fj827xqjs91yqsydf0zmfyw9p4l2jz5yikg3mppz6d7fi8kyrb3";
+      sha256 = "0yx9yn47a8lkfcjmigk79fykxvr80r4m1i35q82sxzynpbm7lcr7";
       type = "gem";
     };
-    version = "2.7.0";
+    version = "0.3.0";
+  };
+  erubi = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nwzxnqhr31fn7nbqmffcysvxjdfl3bhxi0bld5qqhcnfc1xd13x";
+      type = "gem";
+    };
+    version = "1.9.0";
   };
   ffi = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fgwn1grxf4zxmyqmb9i4z2hr111585n9jnk17y6y7hhs7dv1xi6";
+      sha256 = "1kqasqvy8d7r09ri4n6bkdwbk63j7afd9ilsw34nzlgh0qp69ldw";
       type = "gem";
     };
-    version = "1.17.1";
+    version = "1.17.4";
+  };
+  logger = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
+      type = "gem";
+    };
+    version = "1.7.0";
   };
   multi_json = {
     groups = [ "default" ];
@@ -29,26 +49,86 @@
     };
     version = "1.3.6";
   };
+  mustermann = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "163i29mdcr1h0nximk3d51a1fgp7vz3sfasn8p1rjm2d4g3p0qac";
+      type = "gem";
+    };
+    version = "3.1.1";
+  };
+  nio4r = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "18fwy5yqnvgixq3cn0h63lm8jaxsjjxkmj8rhiv8wpzv9271d43c";
+      type = "gem";
+    };
+    version = "2.7.5";
+  };
+  puma = {
+    dependencies = [ "nio4r" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1plgkz6jsf9ilmlqayi2y732wwbg33n65gkc70zcmzmxidhs0v93";
+      type = "gem";
+    };
+    version = "8.2.0";
+  };
   rack = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wr1f3g9rc9i8svfxa9cijajl1661d817s56b2w7rd572zwn0zi0";
+      sha256 = "1k0d8vpg160wjnp344wyn3jp70c8paz3nhglrzninihciz8c2dc2";
       type = "gem";
     };
-    version = "1.6.13";
+    version = "3.2.9";
   };
   rack-protection = {
+    dependencies = [
+      "base64"
+      "logger"
+      "rack"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16as0s0hg7a7mhrcv4dpavawxwdiidbcwlj4ai0l0b26mr6pcx8f";
+      type = "gem";
+    };
+    version = "4.2.2";
+  };
+  rack-session = {
+    dependencies = [
+      "base64"
+      "rack"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1s7zcxlmg88a6dam4aqbgk9xkpy6dkdfqmmcszkkliy3q3w38m2r";
+      type = "gem";
+    };
+    version = "2.1.2";
+  };
+  rackup = {
     dependencies = [ "rack" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0my0wlw4a5l3hs79jkx2xzv7djhajgf8d28k8ai1ddlnxxb0v7ss";
+      sha256 = "0s48d2a0z5f0cg4npvzznf933vipi6j7gmk16yc913kpadkw4ybc";
       type = "gem";
     };
-    version = "1.5.5";
+    version = "2.3.1";
   };
   rb-fsevent = {
     groups = [ "default" ];
@@ -73,7 +153,7 @@
   };
   riemann-dash = {
     dependencies = [
-      "erubis"
+      "erubi"
       "multi_json"
       "sass"
       "sinatra"
@@ -82,9 +162,11 @@
     groups = [ "default" ];
     platforms = [ ];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1h366knb1vx5l4a46ppfr2sb467bb4m448fh8q2al0ixw7wqncvr";
-      type = "gem";
+      fetchSubmodules = false;
+      rev = "82ff64f071c373c93090e9fdf46568757f9c2982";
+      sha256 = "1x4kmh76w795pwg705gc3i9dxzgsaj2lb3f896xbxlsb4pnpd9zk";
+      type = "git";
+      url = "https://github.com/riemann/riemann-dash";
     };
     version = "0.2.14";
   };
@@ -115,37 +197,40 @@
   };
   sinatra = {
     dependencies = [
+      "logger"
+      "mustermann"
       "rack"
       "rack-protection"
+      "rack-session"
       "tilt"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0byxzl7rx3ki0xd7aiv1x8mbah7hzd8f81l65nq8857kmgzj1jqq";
+      sha256 = "0bylk92avw7pn2vkmiichv8p0a1zaflrgmd0dynxfrgb033663is";
       type = "gem";
     };
-    version = "1.4.8";
+    version = "4.2.2";
   };
   tilt = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0szpapi229v3scrvw1pgy0vpjm7z3qlf58m1198kxn70cs278g96";
+      sha256 = "1xx4pdlf8yqjaffwh465hg9q56a9093ibiyi0l5cgqg7jghk5j5q";
       type = "gem";
     };
-    version = "2.6.0";
+    version = "2.10.0";
   };
   webrick = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0s42mxihcl2bx0h9q0v2syl70qndydfkl39a06h9il17p895ya8g";
+      sha256 = "0ca1hr2rxrfw7s613rp4r4bxb454i3ylzniv9b9gxpklqigs3d5y";
       type = "gem";
     };
-    version = "1.3.1";
+    version = "1.9.2";
   };
 }
diff --git a/pkgs/by-name/ri/riemann-dash/package.nix b/pkgs/by-name/ri/riemann-dash/package.nix
index 9e12ed1e12ac..529fcc1f6ee0 100644
--- a/pkgs/by-name/ri/riemann-dash/package.nix
+++ b/pkgs/by-name/ri/riemann-dash/package.nix
@@ -4,8 +4,12 @@
   bundlerUpdateScript,
 }:
 
-bundlerApp {
+let
   pname = "riemann-dash";
+  version = "0.2.14-unstable-2026-04-05";
+in
+(bundlerApp {
+  inherit pname;
   gemdir = ./.;
   exes = [ "riemann-dash" ];
 
@@ -20,4 +24,8 @@ bundlerApp {
     ];
     platforms = lib.platforms.unix;
   };
-}
+}).overrideAttrs
+  {
+    inherit version;
+    name = "${pname}-${version}";
+  }
