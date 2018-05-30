From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: consul-ui fails to build
Date: Wed, 30 May 2018 00:23:30 +0000
Message-ID: <41238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41238
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The consul-ui packages currently fails to build on 18.03 and master.

### Steps to reproduce
```bash
$ nix-shell -p consul-ui
these derivations will be built:
  /nix/store/x8b8xlknjh425ky2l7r7dqsq8s7sf475-ruby2.4.4-json-1.8.2.drv
  /nix/store/qwsf6rywlr5x6xlgjiwa8w3ryj246nys-ruby2.4.4-uglifier-2.7.0.drv
  /nix/store/c2h1qnzv0zgvj12fg2wwl73f4qnc0wxb-consul-ui-deps.drv
  /nix/store/h1cbwca0g7w1cv34qsb87qp2xwb125ph-consul-ui-0.9.3.drv
these paths will be fetched (25.46 MiB download, 76.03 MiB unpacked):
  /nix/store/dh3csihrs75b43d3pdwd5ddnwn24yx9x-ruby2.4.4-libv8-3.16.14.11
  /nix/store/nnklaqsdqmc7qgmvs7d26yq6qqf3czph-ruby2.4.4-therubyracer-0.12.1
  /nix/store/s6di5sbkkwxm3brwhg1zdx9i8jc6y36j-v8-3.16.14.11
copying path '/nix/store/dh3csihrs75b43d3pdwd5ddnwn24yx9x-ruby2.4.4-libv8-3.16.14.11' from 'https://cache.nixos.org'...
copying path '/nix/store/s6di5sbkkwxm3brwhg1zdx9i8jc6y36j-v8-3.16.14.11' from 'https://cache.nixos.org'...
building '/nix/store/x8b8xlknjh425ky2l7r7dqsq8s7sf475-ruby2.4.4-json-1.8.2.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
buildFlags:
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/ldwp1hd5a8riflyqqrz6lwnwjb9c754h-ruby2.4.4-json-1.8.2/lib/ruby/gems/2.4.0/bin
  Gem home: /nix/store/ldwp1hd5a8riflyqqrz6lwnwjb9c754h-ruby2.4.4-json-1.8.2/lib/ruby/gems/2.4.0
Building native extensions. This could take a while...
ERROR:  Error installing /nix/store/5gwiszmhggjw9nii6as7z94yfsaip9yk-json-1.8.2.gem:
        ERROR: Failed to build gem native extension.

    current directory: /nix/store/ldwp1hd5a8riflyqqrz6lwnwjb9c754h-ruby2.4.4-json-1.8.2/lib/ruby/gems/2.4.0/gems/json-1.8.2/ext/json/ext/generator
/nix/store/x932mdkafx2c4dzqznj7cwa6974lywr0-ruby-2.4.4/bin/ruby -r ./siteconf20180530-587-28rntw.rb extconf.rb
creating Makefile

current directory: /nix/store/ldwp1hd5a8riflyqqrz6lwnwjb9c754h-ruby2.4.4-json-1.8.2/lib/ruby/gems/2.4.0/gems/json-1.8.2/ext/json/ext/generator
make "DESTDIR=" clean

current directory: /nix/store/ldwp1hd5a8riflyqqrz6lwnwjb9c754h-ruby2.4.4-json-1.8.2/lib/ruby/gems/2.4.0/gems/json-1.8.2/ext/json/ext/generator
make "DESTDIR="
compiling generator.c
generator.c: In function 'generate_json':
generator.c:867:25: error: 'rb_cFixnum' undeclared (first use in this function); did you mean 'mFixnum'?
     } else if (klass == rb_cFixnum) {
                         ^~~~~~~~~~
                         mFixnum
generator.c:867:25: note: each undeclared identifier is reported only once for each function it appears in
generator.c:869:25: error: 'rb_cBignum' undeclared (first use in this function); did you mean 'rb_cFixnum'?
     } else if (klass == rb_cBignum) {
                         ^~~~~~~~~~
                         rb_cFixnum
generator.c: At top level:
cc1: warning: unrecognized command line option '-Wno-self-assign'
cc1: warning: unrecognized command line option '-Wno-constant-logical-operand'
cc1: warning: unrecognized command line option '-Wno-parentheses-equality'
make: *** [Makefile:242: generator.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/ldwp1hd5a8riflyqqrz6lwnwjb9c754h-ruby2.4.4-json-1.8.2/lib/ruby/gems/2.4.0/gems/json-1.8.2 for inspection.
Results logged to /nix/store/ldwp1hd5a8riflyqqrz6lwnwjb9c754h-ruby2.4.4-json-1.8.2/lib/ruby/gems/2.4.0/extensions/x86_64-linux/2.4.0/json-1.8.2/gem_make.out
builder for '/nix/store/x8b8xlknjh425ky2l7r7dqsq8s7sf475-ruby2.4.4-json-1.8.2.drv' failed with exit code 1
cannot build derivation '/nix/store/c2h1qnzv0zgvj12fg2wwl73f4qnc0wxb-consul-ui-deps.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h1cbwca0g7w1cv34qsb87qp2xwb125ph-consul-ui-0.9.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h1cbwca0g7w1cv34qsb87qp2xwb125ph-consul-ui-0.9.3.drv' failed
```
## Technical details
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.03.132500.2f6440eb09b (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(rin): `""`
 - channels(root): `"nixos-18.03.132500.2f6440eb09b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
## Fix on 18.03

On 18.03, applying the following patch causes the build to succeed:
```diff
diff --git a/pkgs/servers/consul/Gemfile.lock b/pkgs/servers/consul/Gemfile.lock
index cc4df6b2430..0431ffd4d8e 100644
--- a/pkgs/servers/consul/Gemfile.lock
+++ b/pkgs/servers/consul/Gemfile.lock
@@ -1,17 +1,23 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    execjs (2.3.0)
-    json (1.8.2)
-    libv8 (3.16.14.11)
-    ref (1.0.5)
-    sass (3.4.11)
-    therubyracer (0.12.1)
-      libv8 (~> 3.16.14.0)
+    execjs (2.7.0)
+    ffi (1.9.23)
+    libv8 (3.16.14.19)
+    rb-fsevent (0.10.3)
+    rb-inotify (0.9.10)
+      ffi (>= 0.5.0, < 2)
+    ref (2.0.0)
+    sass (3.5.6)
+      sass-listen (~> 4.0.0)
+    sass-listen (4.0.0)
+      rb-fsevent (~> 0.9, >= 0.9.4)
+      rb-inotify (~> 0.9, >= 0.9.7)
+    therubyracer (0.12.3)
+      libv8 (~> 3.16.14.15)
       ref
-    uglifier (2.7.0)
-      execjs (>= 0.3.0)
-      json (>= 1.8.0)
+    uglifier (4.1.10)
+      execjs (>= 0.3.0, < 3)
 
 PLATFORMS
   ruby
@@ -20,3 +26,4 @@ DEPENDENCIES
   sass
   therubyracer
   uglifier
+
diff --git a/pkgs/servers/consul/gemset.nix b/pkgs/servers/consul/gemset.nix
index f87038775be..ed6b516613b 100644
--- a/pkgs/servers/consul/gemset.nix
+++ b/pkgs/servers/consul/gemset.nix
@@ -1,59 +1,87 @@
 {
   execjs = {
-    version = "2.3.0";
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1yz55sf2nd3l666ms6xr18sm2aggcvmb8qr3v53lr4rir32y1yp1";
       type = "gem";
-      sha256 = "097v02bhmzc70j7n0yyf8j0z5wms88zcmgpmggby4hnvqxf41y1h";
     };
+    version = "2.7.0";
   };
-  json = {
-    version = "1.8.2";
+  ffi = {
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0zw6pbyvmj8wafdc7l5h7w20zkp1vbr2805ql5d941g2b20pk4zr";
       type = "gem";
-      sha256 = "0zzvv25vjikavd3b1bp6lvbgj23vv9jvmnl4vpim8pv30z8p6vr5";
     };
+    version = "1.9.23";
   };
   libv8 = {
-    version = "3.16.14.11";
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0271i5sfma05gvhmrmxqb0jj667bl6m54yd49ay6yrdbh1g4wpl1";
+      type = "gem";
+    };
+    version = "3.16.14.19";
+  };
+  rb-fsevent = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1lm1k7wpz69jx7jrc92w3ggczkjyjbfziq5mg62vjnxmzs383xx8";
+      type = "gem";
+    };
+    version = "0.10.3";
+  };
+  rb-inotify = {
+    dependencies = ["ffi"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0yfsgw5n7pkpyky6a9wkf1g9jafxb0ja7gz0qw0y14fd2jnzfh71";
       type = "gem";
-      sha256 = "000vbiy78wk5r1f6p7qncab8ldg7qw5pjz7bchn3lw700gpaacxp";
     };
+    version = "0.9.10";
   };
   ref = {
-    version = "1.0.5";
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "04p4pq4sikly7pvn30dc7v5x2m7fqbfwijci4z1y6a1ilwxzrjii";
       type = "gem";
-      sha256 = "19qgpsfszwc2sfh6wixgky5agn831qq8ap854i1jqqhy1zsci3la";
     };
+    version = "2.0.0";
   };
   sass = {
-    version = "3.4.11";
+    dependencies = ["sass-listen"];
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "19wyzp9qsg8hdkkxlsv713w0qmy66qrdp0shj42587ssx4qhrlag";
       type = "gem";
-      sha256 = "10dncnv7g5v8d1xpw2aaarxjjlm68f7nm02ns2kl8nf3yxi6wzdf";
     };
+    version = "3.5.6";
+  };
+  sass-listen = {
+    dependencies = ["rb-fsevent" "rb-inotify"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0xw3q46cmahkgyldid5hwyiwacp590zj2vmswlll68ryvmvcp7df";
+      type = "gem";
+    };
+    version = "4.0.0";
   };
   therubyracer = {
-    version = "0.12.1";
+    dependencies = ["libv8" "ref"];
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1g95bzs2axjglyjyj6xvsywqgr80bnzlkw7mddxx1fdrak5wni2q";
       type = "gem";
-      sha256 = "106fqimqyaalh7p6czbl5m2j69z8gv7cm10mjb8bbb2p2vlmqmi6";
     };
-    dependencies = [
-      "libv8"
-      "ref"
-    ];
+    version = "0.12.3";
   };
   uglifier = {
-    version = "2.7.0";
+    dependencies = ["execjs"];
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0dycp9c5xiricla6sgvg0vf22i3axs5k1v1607dvl7nv1xkkaczi";
       type = "gem";
-      sha256 = "1x1mnakx086l83a3alj690c6n8kfmb4bk243a6m6yz99s15gbxfq";
     };
-    dependencies = [
-      "execjs"
-      "json"
-    ];
+    version = "4.1.10";
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/consul/ui-lock.patch b/pkgs/servers/consul/ui-lock.patch
new file mode 100644
index 00000000000..fe88a88a446
--- /dev/null
+++ b/pkgs/servers/consul/ui-lock.patch
@@ -0,0 +1,44 @@
+diff --git a/ui/Gemfile.lock b/ui/Gemfile.lock
+index 13c55051..0431ffd4 100644
+--- a/ui/Gemfile.lock
++++ b/ui/Gemfile.lock
+@@ -1,17 +1,23 @@
+ GEM
+   remote: https://rubygems.org/
+   specs:
+-    execjs (2.3.0)
+-    json (1.8.2)
+-    libv8 (3.16.14.15)
+-    ref (1.0.5)
+-    sass (3.4.11)
+-    therubyracer (0.12.1)
+-      libv8 (~> 3.16.14.0)
++    execjs (2.7.0)
++    ffi (1.9.23)
++    libv8 (3.16.14.19)
++    rb-fsevent (0.10.3)
++    rb-inotify (0.9.10)
++      ffi (>= 0.5.0, < 2)
++    ref (2.0.0)
++    sass (3.5.6)
++      sass-listen (~> 4.0.0)
++    sass-listen (4.0.0)
++      rb-fsevent (~> 0.9, >= 0.9.4)
++      rb-inotify (~> 0.9, >= 0.9.7)
++    therubyracer (0.12.3)
++      libv8 (~> 3.16.14.15)
+       ref
+-    uglifier (2.7.0)
+-      execjs (>= 0.3.0)
+-      json (>= 1.8.0)
++    uglifier (4.1.10)
++      execjs (>= 0.3.0, < 3)
+ 
+ PLATFORMS
+   ruby
+@@ -21,5 +27,3 @@ DEPENDENCIES
+   therubyracer
+   uglifier
+ 
+-BUNDLED WITH
+-   1.12.5
diff --git a/pkgs/servers/consul/ui.nix b/pkgs/servers/consul/ui.nix
index b4cbca22c30..704e168a588 100644
--- a/pkgs/servers/consul/ui.nix
+++ b/pkgs/servers/consul/ui.nix
@@ -15,7 +15,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ ruby gems zip ];
 
-  patchPhase = "patchShebangs ./ui/scripts/dist.sh";
+  patches = [ ./ui-lock.patch ];
+
+  postPatch = "patchShebangs ./ui/scripts/dist.sh";
 
   buildPhase = ''
     # Build ui static files
```
## Failure on master

however, on master, it fails with:
```
these derivations will be built:
  /nix/store/sphk9anhzz1mw25xj07yfm26i04mxdxx-consul-ui-0.9.3.drv
building '/nix/store/sphk9anhzz1mw25xj07yfm26i04mxdxx-consul-ui-0.9.3.drv'...
unpacking sources
unpacking source archive /nix/store/jsgamgj6qfhrzkcpil5pjgyny5yknbn6-source
source root is source
patching sources
applying patch /nix/store/18qbzdilaksh1a9l6hskkbhcpq2mmdpf-ui-lock.patch
patching file ui/Gemfile.lock
patching script interpreter paths in ./ui/scripts/dist.sh
./ui/scripts/dist.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
configuring
no configure script, doing nothing
building
`/homeless-shelter` is not a directory.
Bundler will use `/build/bundler/home/unknown' as your home directory temporarily.
`/homeless-shelter` is not a directory.
Bundler will use `/build/bundler/home/unknown' as your home directory temporarily.
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb:99: [BUG] Segmentation fault at 0x0000000000000000
ruby 2.4.4p296 (2018-03-28) [x86_64-linux]

-- Control frame information -----------------------------------------------
c:0030 p:---- s:0144 e:000143 CFUNC  :Run
c:0029 p:0009 s:0140 e:000139 BLOCK  /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/c
c:0028 p:0006 s:0137 e:000136 BLOCK  /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/e [FINISH]
c:0027 p:---- s:0132 e:000131 CFUNC  :TryCatch
c:0026 p:0017 s:0128 E:001810 METHOD /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/e
c:0025 p:0039 s:0124 E:0023d8 BLOCK  /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/c
c:0024 p:0023 s:0119 e:000118 BLOCK  /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/c [FINISH]
c:0023 p:---- s:0116 e:000115 CFUNC  :HandleScope
c:0022 p:0017 s:0112 E:0022f0 BLOCK  /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/c [FINISH]
c:0021 p:---- s:0109 e:000108 CFUNC  :Locker
c:0020 p:0045 s:0105 E:002288 METHOD /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/c
c:0019 p:0022 s:0100 e:000099 METHOD /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/c
c:0018 p:0055 s:0095 E:0021a8 METHOD /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/c
c:0017 p:0034 s:0088 e:000087 BLOCK  /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/ruby_racer_
c:0016 p:0008 s:0084 e:000083 BLOCK  /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/ruby_racer_ [FINISH]
c:0015 p:---- s:0080 e:000079 CFUNC  :Locker
c:0014 p:0025 s:0076 E:001660 METHOD /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/ruby_racer_
c:0013 p:0027 s:0070 E:0015f8 METHOD /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/ruby_racer_ [FINISH]
c:0012 p:---- s:0063 e:000062 CFUNC  :new
c:0011 p:0055 s:0056 e:000055 METHOD /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/runtime.rb:
c:0010 p:0019 s:0050 e:000049 METHOD /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/module.rb:2
c:0009 p:0101 s:0044 e:000043 METHOD /nix/store/l29idkqjshp44x713yyzaq1naq15f435-ruby2.4.4-uglifier-4.1.10/lib/ruby/gems/2.4.0/gems/uglifier-4.1.10/lib/uglifier.rb: [FINISH]
c:0008 p:---- s:0038 e:000037 CFUNC  :new
c:0007 p:0014 s:0033 e:000032 METHOD /nix/store/l29idkqjshp44x713yyzaq1naq15f435-ruby2.4.4-uglifier-4.1.10/lib/ruby/gems/2.4.0/gems/uglifier-4.1.10/lib/uglifier.rb:
c:0006 p:0042 s:0027 e:000025 BLOCK  scripts/compile.rb:35 [FINISH]
c:0005 p:---- s:0022 e:000021 CFUNC  :open
c:0004 p:0019 s:0016 e:000015 BLOCK  scripts/compile.rb:33 [FINISH]
c:0003 p:---- s:0012 e:000011 CFUNC  :each
c:0002 p:0084 s:0008 E:000b10 EVAL   scripts/compile.rb:32 [FINISH]
c:0001 p:0000 s:0003 E:000140 (none) [FINISH]

-- Ruby level backtrace information ----------------------------------------
scripts/compile.rb:32:in `<main>'
scripts/compile.rb:32:in `each'
scripts/compile.rb:33:in `block in <main>'
scripts/compile.rb:33:in `open'
scripts/compile.rb:35:in `block (2 levels) in <main>'
/nix/store/l29idkqjshp44x713yyzaq1naq15f435-ruby2.4.4-uglifier-4.1.10/lib/ruby/gems/2.4.0/gems/uglifier-4.1.10/lib/uglifier.rb:132:in `compile'
/nix/store/l29idkqjshp44x713yyzaq1naq15f435-ruby2.4.4-uglifier-4.1.10/lib/ruby/gems/2.4.0/gems/uglifier-4.1.10/lib/uglifier.rb:132:in `new'
/nix/store/l29idkqjshp44x713yyzaq1naq15f435-ruby2.4.4-uglifier-4.1.10/lib/ruby/gems/2.4.0/gems/uglifier-4.1.10/lib/uglifier.rb:154:in `initialize'
/nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/module.rb:27:in `compile'
/nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/runtime.rb:57:in `compile'
/nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/runtime.rb:57:in `new'
/nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/ruby_racer_runtime.rb:9:in `initialize'
/nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/ruby_racer_runtime.rb:73:in `lock'
/nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/ruby_racer_runtime.rb:73:in `Locker'
/nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/ruby_racer_runtime.rb:75:in `block in lock'
/nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/ruby_racer_runtime.rb:13:in `block in initialize'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb:94:in `eval'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb:204:in `enter'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb:244:in `lock_scope_and_enter'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb:244:in `Locker'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb:245:in `block in lock_scope_and_enter'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb:245:in `HandleScope'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb:248:in `block (2 levels) in lock_scope_and_enter'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb:99:in `block in eval'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/error.rb:83:in `try'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/error.rb:83:in `TryCatch'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/error.rb:84:in `block in try'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb:99:in `block (2 levels) in eval'
/nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb:99:in `Run'

-- Machine register context ------------------------------------------------
 RIP: 0x00007ffff4d7776f RBP: 0x0000000000031a7a RSP: 0x00007fffffff59a0
 RAX: 0x0000000000000000 RBX: 0x00007fffffff5bb0 RCX: 0x000000000000000f
 RDX: 0x0000000000000000 RDI: 0x00007fffffff5ca4 RSI: 0x000020be3fd6cbdc
  R8: 0x000020be3fd6cbe4  R9: 0x000000000000001f R10: 0x000000000000001e
 R11: 0x00007fffffff5bb0 R12: 0x00007fffffff5bb0 R13: 0x000020be3fd6cbe4
 R14: 0x000000000000001e R15: 0x000000000000001e EFL: 0x0000000000010206

-- C level backtrace information -------------------------------------------
/nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/libruby.so.2.4(rb_vm_bugreport+0x769) [0x7ffff7ae9df9]
/nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/libruby.so.2.4 [0x7ffff796a014]
/nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/libruby.so.2.4 [0x7ffff7a5e6ee]
/nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libpthread.so.0 [0x7ffff76b8f10]
/nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so(_ZN2v88internal6String11WriteToFlatItEEvPS1_PT_ii+0x6df) [0x7ffff4d7776f]
/nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so [0x7ffff4e0c585]
/nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so [0x7ffff4e0c4a9]
/nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so [0x7ffff4e12d6e]
/nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so [0x7ffff4d9d28d]
/nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so [0x7ffff4da7840]
/nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so [0x7ffff4da7c75]
/nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so [0x7ffff4c35b46]
/nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so [0x7ffff4d689b6]
/nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so [0x7ffff4dd43f2]
[0x3cc1d15062ee]

-- Other runtime information -----------------------------------------------

* Loaded script: scripts/compile.rb

* Loaded features:

    0 enumerator.so
    1 thread.rb
    2 rational.so
    3 complex.so
    4 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/enc/encdb.so
    5 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/enc/trans/transdb.so
    6 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/unicode_normalize.rb
    7 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/rbconfig.rb
    8 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/compatibility.rb
    9 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/defaults.rb
   10 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/deprecate.rb
   11 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/errors.rb
   12 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/version.rb
   13 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/requirement.rb
   14 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/platform.rb
   15 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/basic_specification.rb
   16 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/stub_specification.rb
   17 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/util/list.rb
   18 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/stringio.so
   19 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/uri/rfc2396_parser.rb
   20 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/uri/rfc3986_parser.rb
   21 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/uri/common.rb
   22 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/uri/generic.rb
   23 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/uri/ftp.rb
   24 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/uri/http.rb
   25 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/uri/https.rb
   26 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/uri/ldap.rb
   27 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/uri/ldaps.rb
   28 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/uri/mailto.rb
   29 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/uri.rb
   30 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/specification.rb
   31 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/exceptions.rb
   32 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/dependency.rb
   33 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/core_ext/kernel_gem.rb
   34 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/monitor.rb
   35 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/core_ext/kernel_require.rb
   36 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems.rb
   37 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/path_support.rb
   38 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/bundler_version_finder.rb
   39 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/version.rb
   40 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/compatibility_guard.rb
   41 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/pathname.so
   42 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/pathname.rb
   43 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/constants.rb
   44 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/util.rb
   45 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/user_interaction.rb
   46 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/etc.so
   47 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/config_file.rb
   48 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/rubygems_integration.rb
   49 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/current_ruby.rb
   50 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/shared_helpers.rb
   51 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/fileutils/lib/fileutils.rb
   52 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendored_fileutils.rb
   53 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/errors.rb
   54 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/environment_preserver.rb
   55 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/plugin/api.rb
   56 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/plugin.rb
   57 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/source/git.rb
   58 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/source/installed.rb
   59 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/source/specific_file.rb
   60 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/source/local.rb
   61 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/source/lock.rb
   62 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/source/vendor.rb
   63 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/source.rb
   64 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/gem_helpers.rb
   65 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/match_platform.rb
   66 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/rubygems_ext.rb
   67 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/build_metadata.rb
   68 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler.rb
   69 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/settings.rb
   70 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/ext/builder.rb
   71 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/fileutils.rb
   72 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/tmpdir.rb
   73 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/ui.rb
   74 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/ui/silent.rb
   75 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/ui/rg_proxy.rb
   76 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/feature_flag.rb
   77 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/source.rb
   78 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/source/path.rb
   79 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/source/git.rb
   80 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/source/rubygems.rb
   81 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/lockfile_parser.rb
   82 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/set.rb
   83 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/definition.rb
   84 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/dependency.rb
   85 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/ruby_dsl.rb
   86 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/dsl.rb
   87 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/source_list.rb
   88 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/source/metadata.rb
   89 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/lazy_specification.rb
   90 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/index.rb
   91 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/tsort.rb
   92 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/forwardable/impl.rb
   93 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/forwardable.rb
   94 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/spec_set.rb
   95 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/compatibility.rb
   96 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/gem_metadata.rb
   97 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/delegates/specification_provider.rb
   98 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/errors.rb
   99 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/dependency_graph/action.rb
  100 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/dependency_graph/add_edge_no_circular.rb
  101 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/dependency_graph/add_vertex.rb
  102 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/dependency_graph/delete_edge.rb
  103 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/dependency_graph/detach_vertex_named.rb
  104 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/dependency_graph/set_payload.rb
  105 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/dependency_graph/tag.rb
  106 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/dependency_graph/log.rb
  107 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/dependency_graph/vertex.rb
  108 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/dependency_graph.rb
  109 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/state.rb
  110 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/modules/specification_provider.rb
  111 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/delegates/resolution_state.rb
  112 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/resolution.rb
  113 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/resolver.rb
  114 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo/modules/ui.rb
  115 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendor/molinillo/lib/molinillo.rb
  116 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/vendored_molinillo.rb
  117 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/resolver/spec_group.rb
  118 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/resolver.rb
  119 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/gem_version_promoter.rb
  120 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/source/gemspec.rb
  121 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/runtime.rb
  122 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/dep_proxy.rb
  123 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/remote_specification.rb
  124 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/stub_specification.rb
  125 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/endpoint_specification.rb
  126 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/ruby_version.rb
  127 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/bundler/setup.rb
  128 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/json/version.rb
  129 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/ostruct.rb
  130 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/json/generic_object.rb
  131 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/json/common.rb
  132 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/json/ext/parser.so
  133 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/json/ext/generator.so
  134 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/json/ext.rb
  135 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/json.rb
  136 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/base64.rb
  137 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/version.rb
  138 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/module.rb
  139 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/encoding.rb
  140 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/runtime.rb
  141 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/disabled_runtime.rb
  142 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/duktape_runtime.rb
  143 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/external_runtime.rb
  144 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/ruby_racer_runtime.rb
  145 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/ruby_rhino_runtime.rb
  146 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/mini_racer_runtime.rb
  147 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs/runtimes.rb
  148 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/version.rb
  149 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/delegate.rb
  150 /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/weakref.rb
  151 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/weak.rb
  152 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/init.so
  153 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/error.rb
  154 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/stack.rb
  155 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/fundamental.rb
  156 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref/abstract_reference_value_map.rb
  157 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref/abstract_reference_key_map.rb
  158 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref/reference.rb
  159 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref/reference_queue.rb
  160 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref/soft_reference.rb
  161 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref/weak_reference/weak_ref.rb
  162 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref/soft_key_map.rb
  163 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref/soft_value_map.rb
  164 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref/strong_reference.rb
  165 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref/weak_key_map.rb
  166 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref/weak_value_map.rb
  167 /nix/store/61zqaandb6an9wmxgbl9pc6my9265bdd-ruby2.4.4-ref-2.0.0/lib/ruby/gems/2.4.0/gems/ref-2.0.0/lib/ref.rb
  168 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/indentity.rb
  169 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/reference.rb
  170 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/primitive.rb
  171 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/code.rb
  172 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/class.rb
  173 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/object.rb
  174 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/time.rb
  175 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/hash.rb
  176 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/array.rb
  177 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/proc.rb
  178 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/method.rb
  179 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/symbol.rb
  180 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/string.rb
  181 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion/integer.rb
  182 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/conversion.rb
  183 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/access/names.rb
  184 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/access/indices.rb
  185 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/access/invocation.rb
  186 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/access.rb
  187 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/context.rb
  188 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/object.rb
  189 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/array.rb
  190 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/function.rb
  191 /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8.rb
  192 /nix/store/sissriig0px3ipsadvr5vq7zgl0g07hw-ruby2.4.4-execjs-2.7.0/lib/ruby/gems/2.4.0/gems/execjs-2.7.0/lib/execjs.rb
  193 /nix/store/l29idkqjshp44x713yyzaq1naq15f435-ruby2.4.4-uglifier-4.1.10/lib/ruby/gems/2.4.0/gems/uglifier-4.1.10/lib/uglifier/version.rb
  194 /nix/store/l29idkqjshp44x713yyzaq1naq15f435-ruby2.4.4-uglifier-4.1.10/lib/ruby/gems/2.4.0/gems/uglifier-4.1.10/lib/uglifier.rb

* Process memory map:

00400000-00401000 r-xp 00000000 fe:02 2939015                            /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/bin/ruby
00600000-00601000 r--p 00000000 fe:02 2939015                            /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/bin/ruby
00601000-00602000 rw-p 00001000 fe:02 2939015                            /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/bin/ruby
00602000-0119b000 rw-p 00000000 00:00 0                                  [heap]
1e08f4ab000-1e08f4ac000 r-xp 00000000 00:00 0
1783acd00000-1783acd25000 rw-p 00000000 00:00 0
1854186d8000-1854186d9000 r-xp 00000000 00:00 0
18cf84800000-18cf84900000 rw-p 00000000 00:00 0
1cae92100000-1cae92125000 rw-p 00000000 00:00 0
1f4497f00000-1f4497f85000 rw-p 00000000 00:00 0
20be3fd00000-20be3fe00000 rw-p 00000000 00:00 0
20ec4d8eb000-20ec4d8ec000 r-xp 00000000 00:00 0
245e5dd35000-245e5dd36000 r-xp 00000000 00:00 0
32ac44795000-32ac44796000 r-xp 00000000 00:00 0
3378ca000000-3378caf00000 ---p 00000000 00:00 0
3378caf00000-3378cb000000 rw-p 00000000 00:00 0
3378cb000000-3378cbf00000 ---p 00000000 00:00 0
3378cbf00000-3378cc000000 rw-p 00000000 00:00 0
36c36fc00000-36c36fc35000 rw-p 00000000 00:00 0
392fcbedd000-392fcbf00000 ---p 00000000 00:00 0
392fcbf00000-392fcbf20000 rw-p 00000000 00:00 0
392fcbf20000-392fcbf3d000 ---p 00000000 00:00 0
3cc1d12e9000-3cc1d1300000 ---p 00000000 00:00 0
3cc1d1300000-3cc1d1305000 rw-p 00000000 00:00 0
3cc1d1305000-3cc1d1306000 ---p 00000000 00:00 0
3cc1d1306000-3cc1d1307000 rwxp 00000000 00:00 0
3cc1d1307000-3cc1d1400000 ---p 00000000 00:00 0
3cc1d1400000-3cc1d1405000 rw-p 00000000 00:00 0
3cc1d1405000-3cc1d1406000 ---p 00000000 00:00 0
3cc1d1406000-3cc1d1407000 rwxp 00000000 00:00 0
3cc1d1407000-3cc1d1500000 ---p 00000000 00:00 0
3cc1d1500000-3cc1d1505000 rw-p 00000000 00:00 0
3cc1d1505000-3cc1d1506000 ---p 00000000 00:00 0
3cc1d1506000-3cc1d15ff000 rwxp 00000000 00:00 0
3cc1d15ff000-3cc1f12e9000 ---p 00000000 00:00 0
3d004b92f000-3d004bb2f000 rw-p 00000000 00:00 0
7ffff0000000-7ffff0021000 rw-p 00000000 00:00 0
7ffff0021000-7ffff4000000 ---p 00000000 00:00 0
7ffff413f000-7ffff4488000 r--s 00000000 fe:02 2939045                    /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/libruby.so.2.4.4
7ffff4488000-7ffff44d4000 rw-p 00000000 00:00 0
7ffff44d4000-7ffff4561000 rw-p 00000000 00:00 0
7ffff4586000-7ffff45ec000 rw-p 00000000 00:00 0
7ffff45ec000-7ffff4602000 r-xp 00000000 fe:02 4618075                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libgcc_s.so.1
7ffff4602000-7ffff4801000 ---p 00016000 fe:02 4618075                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libgcc_s.so.1
7ffff4801000-7ffff4802000 rw-p 00015000 fe:02 4618075                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libgcc_s.so.1
7ffff4802000-7ffff497a000 r-xp 00000000 fe:02 2936062                    /nix/store/j95rd24lc8755x0l04369g4qmw9gf2vc-gcc-7.3.0-lib/lib/libstdc++.so.6.0.24
7ffff497a000-7ffff4b79000 ---p 00178000 fe:02 2936062                    /nix/store/j95rd24lc8755x0l04369g4qmw9gf2vc-gcc-7.3.0-lib/lib/libstdc++.so.6.0.24
7ffff4b79000-7ffff4b85000 r--p 00177000 fe:02 2936062                    /nix/store/j95rd24lc8755x0l04369g4qmw9gf2vc-gcc-7.3.0-lib/lib/libstdc++.so.6.0.24
7ffff4b85000-7ffff4b86000 rw-p 00183000 fe:02 2936062                    /nix/store/j95rd24lc8755x0l04369g4qmw9gf2vc-gcc-7.3.0-lib/lib/libstdc++.so.6.0.24
7ffff4b86000-7ffff4b89000 rw-p 00000000 00:00 0
7ffff4b89000-7ffff5056000 r-xp 00000000 fe:02 2939002                    /nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so
7ffff5056000-7ffff5255000 ---p 004cd000 fe:02 2939002                    /nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so
7ffff5255000-7ffff5276000 r--p 004cc000 fe:02 2939002                    /nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so
7ffff5276000-7ffff527b000 rw-p 004ed000 fe:02 2939002                    /nix/store/7n9abfyrkdd8xbl07086qahs56m7y3z7-v8-3.16.14.11/lib/libv8.so
7ffff527b000-7ffff527f000 rw-p 00000000 00:00 0
7ffff527f000-7ffff52ad000 r-xp 00000000 fe:02 2946195                    /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/init.so
7ffff52ad000-7ffff54ad000 ---p 0002e000 fe:02 2946195                    /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/init.so
7ffff54ad000-7ffff54af000 r--p 0002e000 fe:02 2946195                    /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/init.so
7ffff54af000-7ffff54b0000 rw-p 00030000 fe:02 2946195                    /nix/store/kcvjhp2bjfi6c3lkhhb598b0k6i2gn3d-ruby2.4.4-therubyracer-0.12.3/lib/ruby/gems/2.4.0/gems/therubyracer-0.12.3/lib/v8/init.so
7ffff54b0000-7ffff54ba000 r-xp 00000000 fe:02 28449266                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/json/ext/generator.so
7ffff54ba000-7ffff56ba000 ---p 0000a000 fe:02 28449266                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/json/ext/generator.so
7ffff56ba000-7ffff56bb000 r--p 0000a000 fe:02 28449266                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/json/ext/generator.so
7ffff56bb000-7ffff56bc000 rw-p 0000b000 fe:02 28449266                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/json/ext/generator.so
7ffff56bc000-7ffff56c2000 r-xp 00000000 fe:02 28449267                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/json/ext/parser.so
7ffff56c2000-7ffff58c1000 ---p 00006000 fe:02 28449267                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/json/ext/parser.so
7ffff58c1000-7ffff58c2000 r--p 00005000 fe:02 28449267                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/json/ext/parser.so
7ffff58c2000-7ffff58c3000 rw-p 00006000 fe:02 28449267                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/json/ext/parser.so
7ffff58c3000-7ffff58ce000 r-xp 00000000 fe:02 4618096                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_files-2.27.so
7ffff58ce000-7ffff5acd000 ---p 0000b000 fe:02 4618096                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_files-2.27.so
7ffff5acd000-7ffff5ace000 r--p 0000a000 fe:02 4618096                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_files-2.27.so
7ffff5ace000-7ffff5acf000 rw-p 0000b000 fe:02 4618096                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_files-2.27.so
7ffff5acf000-7ffff5ad5000 rw-p 00000000 00:00 0
7ffff5ad5000-7ffff5ae9000 r-xp 00000000 fe:02 4618084                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnsl-2.27.so
7ffff5ae9000-7ffff5ce9000 ---p 00014000 fe:02 4618084                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnsl-2.27.so
7ffff5ce9000-7ffff5cea000 r--p 00014000 fe:02 4618084                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnsl-2.27.so
7ffff5cea000-7ffff5ceb000 rw-p 00015000 fe:02 4618084                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnsl-2.27.so
7ffff5ceb000-7ffff5ced000 rw-p 00000000 00:00 0
7ffff5ced000-7ffff5cf7000 r-xp 00000000 fe:02 4618102                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_nis-2.27.so
7ffff5cf7000-7ffff5ef7000 ---p 0000a000 fe:02 4618102                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_nis-2.27.so
7ffff5ef7000-7ffff5ef8000 r--p 0000a000 fe:02 4618102                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_nis-2.27.so
7ffff5ef8000-7ffff5ef9000 rw-p 0000b000 fe:02 4618102                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_nis-2.27.so
7ffff5ef9000-7ffff5f00000 r-xp 00000000 fe:02 4618087                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_compat-2.27.so
7ffff5f00000-7ffff60ff000 ---p 00007000 fe:02 4618087                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_compat-2.27.so
7ffff60ff000-7ffff6100000 r--p 00006000 fe:02 4618087                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_compat-2.27.so
7ffff6100000-7ffff6101000 rw-p 00007000 fe:02 4618087                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libnss_compat-2.27.so
7ffff6101000-7ffff6107000 r-xp 00000000 fe:02 27411636                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/etc.so
7ffff6107000-7ffff6306000 ---p 00006000 fe:02 27411636                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/etc.so
7ffff6306000-7ffff6307000 r--p 00005000 fe:02 27411636                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/etc.so
7ffff6307000-7ffff6308000 rw-p 00006000 fe:02 27411636                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/etc.so
7ffff6308000-7ffff6310000 r-xp 00000000 fe:02 27411644                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/pathname.so
7ffff6310000-7ffff650f000 ---p 00008000 fe:02 27411644                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/pathname.so
7ffff650f000-7ffff6510000 r--p 00007000 fe:02 27411644                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/pathname.so
7ffff6510000-7ffff6511000 rw-p 00008000 fe:02 27411644                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/pathname.so
7ffff6511000-7ffff651a000 r-xp 00000000 fe:02 27411652                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/stringio.so
7ffff651a000-7ffff6719000 ---p 00009000 fe:02 27411652                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/stringio.so
7ffff6719000-7ffff671a000 r--p 00008000 fe:02 27411652                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/stringio.so
7ffff671a000-7ffff671b000 rw-p 00009000 fe:02 27411652                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/stringio.so
7ffff671b000-7ffff671e000 r-xp 00000000 fe:02 27930492                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/enc/trans/transdb.so
7ffff671e000-7ffff691d000 ---p 00003000 fe:02 27930492                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/enc/trans/transdb.so
7ffff691d000-7ffff691e000 r--p 00002000 fe:02 27930492                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/enc/trans/transdb.so
7ffff691e000-7ffff691f000 rw-p 00003000 fe:02 27930492                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/enc/trans/transdb.so
7ffff691f000-7ffff6921000 r-xp 00000000 fe:02 27798620                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/enc/encdb.so
7ffff6921000-7ffff6b20000 ---p 00002000 fe:02 27798620                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/enc/encdb.so
7ffff6b20000-7ffff6b21000 r--p 00001000 fe:02 27798620                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/enc/encdb.so
7ffff6b21000-7ffff6b22000 rw-p 00002000 fe:02 27798620                   /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/ruby/2.4.0/x86_64-linux/enc/encdb.so
7ffff6b22000-7ffff6ccc000 r-xp 00000000 fe:02 4618061                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libc-2.27.so
7ffff6ccc000-7ffff6ecc000 ---p 001aa000 fe:02 4618061                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libc-2.27.so
7ffff6ecc000-7ffff6ed0000 r--p 001aa000 fe:02 4618061                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libc-2.27.so
7ffff6ed0000-7ffff6ed2000 rw-p 001ae000 fe:02 4618061                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libc-2.27.so
7ffff6ed2000-7ffff6ed6000 rw-p 00000000 00:00 0
7ffff6ed6000-7ffff7069000 r-xp 00000000 fe:02 4618076                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libm-2.27.so
7ffff7069000-7ffff7269000 ---p 00193000 fe:02 4618076                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libm-2.27.so
7ffff7269000-7ffff726a000 r--p 00193000 fe:02 4618076                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libm-2.27.so
7ffff726a000-7ffff726b000 rw-p 00194000 fe:02 4618076                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libm-2.27.so
7ffff726b000-7ffff7273000 r-xp 00000000 fe:02 4618068                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libcrypt-2.27.so
7ffff7273000-7ffff7473000 ---p 00008000 fe:02 4618068                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libcrypt-2.27.so
7ffff7473000-7ffff7474000 r--p 00008000 fe:02 4618068                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libcrypt-2.27.so
7ffff7474000-7ffff7475000 rw-p 00009000 fe:02 4618068                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libcrypt-2.27.so
7ffff7475000-7ffff74a3000 rw-p 00000000 00:00 0
7ffff74a3000-7ffff74a6000 r-xp 00000000 fe:02 4618071                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libdl-2.27.so
7ffff74a6000-7ffff76a5000 ---p 00003000 fe:02 4618071                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libdl-2.27.so
7ffff76a5000-7ffff76a6000 r--p 00002000 fe:02 4618071                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libdl-2.27.so
7ffff76a6000-7ffff76a7000 rw-p 00003000 fe:02 4618071                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libdl-2.27.so
7ffff76a7000-7ffff76c0000 r-xp 00000000 fe:02 4618109                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libpthread-2.27.so
7ffff76c0000-7ffff78c0000 ---p 00019000 fe:02 4618109                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libpthread-2.27.so
7ffff78c0000-7ffff78c1000 r--p 00019000 fe:02 4618109                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libpthread-2.27.so
7ffff78c1000-7ffff78c2000 rw-p 0001a000 fe:02 4618109                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libpthread-2.27.so
7ffff78c2000-7ffff78c6000 rw-p 00000000 00:00 0
7ffff78c6000-7ffff7bc0000 r-xp 00000000 fe:02 2939045                    /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/libruby.so.2.4.4
7ffff7bc0000-7ffff7dbf000 ---p 002fa000 fe:02 2939045                    /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/libruby.so.2.4.4
7ffff7dbf000-7ffff7dc7000 r--p 002f9000 fe:02 2939045                    /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/libruby.so.2.4.4
7ffff7dc7000-7ffff7dc8000 rw-p 00301000 fe:02 2939045                    /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/lib/libruby.so.2.4.4
7ffff7dc8000-7ffff7dd8000 rw-p 00000000 00:00 0
7ffff7dd8000-7ffff7dfd000 r-xp 00000000 fe:02 4618052                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/ld-2.27.so
7ffff7e04000-7ffff7e27000 r--s 00000000 fe:02 4618109                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/libpthread-2.27.so
7ffff7e27000-7ffff7eb9000 rw-p 00000000 00:00 0
7ffff7ed7000-7ffff7ed9000 r--s 00000000 fe:02 2939015                    /nix/store/qqp2z0magjvy75kr6fr3l4bjzzlw2h53-ruby-2.4.4/bin/ruby
7ffff7ed9000-7ffff7eda000 ---p 00000000 00:00 0
7ffff7eda000-7ffff7eea000 rw-p 00000000 00:00 0
7ffff7eea000-7ffff7eeb000 ---p 00000000 00:00 0
7ffff7eeb000-7ffff7ff7000 rw-p 00000000 00:00 0
7ffff7ff7000-7ffff7ffa000 r--p 00000000 00:00 0                          [vvar]
7ffff7ffa000-7ffff7ffc000 r-xp 00000000 00:00 0                          [vdso]
7ffff7ffc000-7ffff7ffd000 r--p 00024000 fe:02 4618052                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/ld-2.27.so
7ffff7ffd000-7ffff7ffe000 rw-p 00025000 fe:02 4618052                    /nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/ld-2.27.so
7ffff7ffe000-7ffff7fff000 rw-p 00000000 00:00 0
7fffff800000-7ffffffff000 rw-p 00000000 00:00 0                          [stack]
ffffffffff600000-ffffffffff601000 r-xp 00000000 00:00 0                  [vsyscall]


[NOTE]
You may have encountered a bug in the Ruby interpreter or extension libraries.
Bug reports are welcome.
For details: http://www.ruby-lang.org/bugreport.html

/build/source/ui/scripts/dist.sh: line 21:   637 Aborted                 bundle exec ruby scripts/compile.rb
make: *** [GNUmakefile:10: dist] Error 134
builder for '/nix/store/sphk9anhzz1mw25xj07yfm26i04mxdxx-consul-ui-0.9.3.drv' failed with exit code 2
error: build of '/nix/store/sphk9anhzz1mw25xj07yfm26i04mxdxx-consul-ui-0.9.3.drv' failed
```
## Misc

I've tried various things including using different versions of ruby and bundler, but none have solved the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41238
