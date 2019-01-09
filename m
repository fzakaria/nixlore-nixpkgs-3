From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] wip
Date: Wed, 09 Jan 2019 07:45:36 +0000
Message-ID: <53691.patch.19fe90f4dc0a@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/19fe90f4dc0aa8ef0e478f44c27449c8ce323e53
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concourse/assets/main/default.nix         |  55 +-
 .../concourse/assets/main/elm-srcs.nix        | 137 +++
 .../concourse/assets/main/versions.dat        | Bin 0 -> 100830 bytes
 .../concourse/assets/main/yarn.nix            | 820 +++--------------
 .../concourse/default.nix                     |   9 +-
 .../continuous-integration/concourse/deps.nix | 846 ++++++++++++++++--
 6 files changed, 1076 insertions(+), 791 deletions(-)
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/main/elm-srcs.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/main/versions.dat

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix
index 5b92b832f784..00a63e124a3f 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix
@@ -1,6 +1,8 @@
 {
   cacert,
+  elmPackages,
   gmp,
+  lib,
   mkYarnPackage,
   nodePackages,
   nss,
@@ -9,20 +11,52 @@
   stdenv,
   zlib,
 }:
+let
+  mkElmPackage =
+    { srcs ? ./elm-srcs.nix
+    , src
+    , name
+    , srcdir ? "./src"
+    , targets ? []
+    , versionsDat ? ./versions.dat
+    }:
+    stdenv.mkDerivation {
+      inherit name src;
+
+      buildInputs = [ elmPackages.elm ];
+
+      buildPhase = elmPackages.fetchElmDeps {
+        elmPackages = import srcs;
+        inherit versionsDat;
+      };
+
+      installPhase = let
+        elmfile = module: "${srcdir}/${builtins.replaceStrings ["."] ["/"] module}.elm";
+      in ''
+        mkdir -p $out/share/doc
+        ${lib.concatStrings (map (module: ''
+          echo "compiling ${elmfile module}"
+          elm make ${elmfile module} --output $out/${module}.js
+        '') targets)}
+      '';
+    };
+  elm-package = mkElmPackage {
+    src = src + "/web/elm";
+    name = "concourse-web";
+    targets = [ "Main" ];
+  };
+in
 mkYarnPackage {
   name = "concourse-main-assets";
-  nativeBuildInputs = [ nodePackages.yarn patchelf cacert ];
+  nativeBuildInputs = [
+    cacert
+    nodePackages.uglify-js
+    nodePackages.yarn
+    patchelf
+  ];
   buildInputs = [ cacert ];
   inherit src;
   yarnNix = ./yarn.nix;
-  pkgConfig = {
-    elm = {
-      postInstall = ''
-        find . -type f -executable -exec patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" {} \;
-        find . -type f -executable -exec patchelf --set-rpath "${gmp}/lib:${zlib}/lib:${nss}/lib" {} \;
-      '';
-    };
-  };
   yarnFlags = [
     "--offline"
     "--frozen-lockfile"
@@ -30,7 +64,8 @@ mkYarnPackage {
   preBuild = ''
     mkdir -p elm_home
     export HOME=`realpath elm_home`
-    yarn build
+    yarn run build-less
+    uglifyjs < ${elm-package}/Main.js > web/public/elm.min.js
   '';
   installPhase = ''
     mkdir -p $out
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/main/elm-srcs.nix b/pkgs/development/tools/continuous-integration/concourse/assets/main/elm-srcs.nix
new file mode 100644
index 000000000000..0eaa0879f58e
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/main/elm-srcs.nix
@@ -0,0 +1,137 @@
+{
+
+      "krisajenkins/remotedata" = {
+        sha256 = "0sjrgpsy4aci0h6qndqx70cnfd065hlkh1rxk0lc93z22sdj4knl";
+        version = "5.0.0";
+      };
+
+      "vito/elm-ansi" = {
+        sha256 = "0l9sav5nyr4302g1gk6dr1y42mvnz82qh7qqz4f4rdzxgbs30l2y";
+        version = "9.0.1";
+      };
+
+      "elm-community/maybe-extra" = {
+        sha256 = "10jykkdmqpvhbcm50867a894272j4z6jc9r5jy35cz8jfi9j8xv9";
+        version = "5.0.0";
+      };
+
+      "elm/json" = {
+        sha256 = "0kjwrz195z84kwywaxhhlnpl3p251qlbm5iz6byd6jky2crmyqyh";
+        version = "1.1.3";
+      };
+
+      "truqu/elm-base64" = {
+        sha256 = "12w68b4idbs2vn0gm0lj354pm745jb7n0fj69408mpvh5r1z4m1b";
+        version = "2.0.4";
+      };
+
+      "elm/regex" = {
+        sha256 = "0lijsp50w7n1n57mjg6clpn9phly8vvs07h0qh2rqcs0f1jqvsa2";
+        version = "1.0.0";
+      };
+
+      "elm/html" = {
+        sha256 = "1n3gpzmpqqdsldys4ipgyl1zacn0kbpc3g4v3hdpiyfjlgh8bf3k";
+        version = "1.0.0";
+      };
+
+      "NoRedInk/elm-simple-fuzzy" = {
+        sha256 = "17nzrwaax86db0fg6sdiqzsrkmsczdi9q3xmp7i7yinin42b52dq";
+        version = "1.0.3";
+      };
+
+      "elm/svg" = {
+        sha256 = "1cwcj73p61q45wqwgqvrvz3aypjyy3fw732xyxdyj6s256hwkn0k";
+        version = "1.0.1";
+      };
+
+      "arturopala/elm-monocle" = {
+        sha256 = "1vqjx5b90iaxs9kd3l7wa0qngnfis16isx9vfnbm29y1fndzy7a3";
+        version = "2.1.0";
+      };
+
+      "fapian/elm-html-aria" = {
+        sha256 = "0fm4kbd5sk8gkini29ssc1paaa5z2x43ahsspl1yhf4gq6ban3q6";
+        version = "1.4.0";
+      };
+
+      "elm/parser" = {
+        sha256 = "0a3cxrvbm7mwg9ykynhp7vjid58zsw03r63qxipxp3z09qks7512";
+        version = "1.1.0";
+      };
+
+      "elm/browser" = {
+        sha256 = "1zlmx672glg7fdgkvh5jm47y85pv7pdfr5mkhg6x7ar6k000vyka";
+        version = "1.0.1";
+      };
+
+      "matthewsj/elm-ordering" = {
+        sha256 = "1lwd442p7jm5qbr3harmxmfxs3xhmdm72azyy2w37qahmzs917qa";
+        version = "2.0.0";
+      };
+
+      "elm-community/json-extra" = {
+        sha256 = "0gsd0d6vlxw810yvx6k7nda13j09fsfibwhsqlaxb3z3f2vidygc";
+        version = "4.0.0";
+      };
+
+      "elm/core" = {
+        sha256 = "10kr86h4v5h4p0586q406a5wbl8xvr1jyrf6097zp2wb8sv21ylw";
+        version = "1.0.0";
+      };
+
+      "elm/url" = {
+        sha256 = "0av8x5syid40sgpl5vd7pry2rq0q4pga28b4yykn9gd9v12rs3l4";
+        version = "1.0.0";
+      };
+
+      "ryannhg/date-format" = {
+        sha256 = "1hjic1nrfiss5wjqsqvh0szb85ivjglmarcq1j8xl67z3ygv3lvi";
+        version = "2.3.0";
+      };
+
+      "elm-community/list-extra" = {
+        sha256 = "0ngynq305b45zkz0398z66ldb1xl3jjnzdrj8fddim1zxjv2jdiw";
+        version = "8.1.0";
+      };
+
+      "lukewestby/elm-http-builder" = {
+        sha256 = "1rby7lfsaj9iv9dlvy0h4arixg5y04p0jbn5hrpi62bj3qf7ap7f";
+        version = "6.0.0";
+      };
+
+      "elm/http" = {
+        sha256 = "1igmm89ialzrjib1j8xagkxalq1x2gj4l0hfxcd66mpwmvg7psl8";
+        version = "1.0.0";
+      };
+
+      "elm/time" = {
+        sha256 = "0vch7i86vn0x8b850w1p69vplll1bnbkp8s383z7pinyg94cm2z1";
+        version = "1.0.0";
+      };
+
+      "avh4/elm-fifo" = {
+        sha256 = "1ka0iz2psr75h4qz7hh5z1prclah1nais9aaycaxapfd7inqmrrc";
+        version = "1.0.4";
+      };
+
+      "rtfeldman/elm-hex" = {
+        sha256 = "1y0aa16asvwdqmgbskh5iba6psp43lkcjjw9mgzj3gsrg33lp00d";
+        version = "1.0.0";
+      };
+
+      "Skinney/murmur3" = {
+        sha256 = "1iiia68w8wlp2qjilyqgnzgjcxby47gla3rw5minj8i5c64zk18j";
+        version = "2.0.8";
+      };
+
+      "elm/virtual-dom" = {
+        sha256 = "0q1v5gi4g336bzz1lgwpn5b1639lrn63d8y6k6pimcyismp2i1yg";
+        version = "1.0.2";
+      };
+
+      "rtfeldman/elm-iso8601-date-strings" = {
+        sha256 = "1n4zhm00m37fgy4vb6cayplm4yz6k78ijbmqajrqfnbsyc26p8wr";
+        version = "1.1.2";
+      };
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/main/versions.dat b/pkgs/development/tools/continuous-integration/concourse/assets/main/versions.dat
new file mode 100644
index 0000000000000000000000000000000000000000..c2803367c5a9fe9ec49e09a552bb1ddd98a364b4
GIT binary patch
literal 100830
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

literal 0
HcmV?d00001

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix b/pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix
index 35489d600c6b..e5ae5bb92895 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix
@@ -2,6 +2,15 @@
   offline_cache = linkFarm "offline" packages;
   packages = [
 
+    {
+      name = "svg-3.5.95.tgz";
+      path = fetchurl {
+        name = "svg-3.5.95.tgz";
+        url  = "https://registry.yarnpkg.com/@mdi/svg/-/svg-3.5.95.tgz";
+        sha1 = "9e5c3dda43957bb436b75d5e0f3f7e57d8d2efb7";
+      };
+    }
+
     {
       name = "abbrev-1.1.1.tgz";
       path = fetchurl {
@@ -20,15 +29,6 @@
       };
     }
 
-    {
-      name = "ajv-4.11.8.tgz";
-      path = fetchurl {
-        name = "ajv-4.11.8.tgz";
-        url  = "https://registry.yarnpkg.com/ajv/-/ajv-4.11.8.tgz";
-        sha1 = "82ffb02b29e662ae53bdc20af15947706739c536";
-      };
-    }
-
     {
       name = "ajv-5.5.2.tgz";
       path = fetchurl {
@@ -83,15 +83,6 @@
       };
     }
 
-    {
-      name = "anymatch-1.3.2.tgz";
-      path = fetchurl {
-        name = "anymatch-1.3.2.tgz";
-        url  = "https://registry.yarnpkg.com/anymatch/-/anymatch-1.3.2.tgz";
-        sha1 = "553dcb8f91e3c889845dfdba34c77721b90b9d7a";
-      };
-    }
-
     {
       name = "anymatch-2.0.0.tgz";
       path = fetchurl {
@@ -119,15 +110,6 @@
       };
     }
 
-    {
-      name = "arr-diff-2.0.0.tgz";
-      path = fetchurl {
-        name = "arr-diff-2.0.0.tgz";
-        url  = "https://registry.yarnpkg.com/arr-diff/-/arr-diff-2.0.0.tgz";
-        sha1 = "8f3b827f955a8bd669697e4a4256ac3ceae356cf";
-      };
-    }
-
     {
       name = "arr-diff-4.0.0.tgz";
       path = fetchurl {
@@ -164,15 +146,6 @@
       };
     }
 
-    {
-      name = "array-unique-0.2.1.tgz";
-      path = fetchurl {
-        name = "array-unique-0.2.1.tgz";
-        url  = "https://registry.yarnpkg.com/array-unique/-/array-unique-0.2.1.tgz";
-        sha1 = "a1d97ccafcbc2625cc70fadceb36a50c58b01a53";
-      };
-    }
-
     {
       name = "array-unique-0.3.2.tgz";
       path = fetchurl {
@@ -209,15 +182,6 @@
       };
     }
 
-    {
-      name = "assert-plus-0.2.0.tgz";
-      path = fetchurl {
-        name = "assert-plus-0.2.0.tgz";
-        url  = "https://registry.yarnpkg.com/assert-plus/-/assert-plus-0.2.0.tgz";
-        sha1 = "d74e1b87e7affc0db8aadb7021f3fe48101ab234";
-      };
-    }
-
     {
       name = "assign-symbols-1.0.0.tgz";
       path = fetchurl {
@@ -237,20 +201,20 @@
     }
 
     {
-      name = "async-limiter-1.0.0.tgz";
+      name = "async-each-1.0.2.tgz";
       path = fetchurl {
-        name = "async-limiter-1.0.0.tgz";
-        url  = "https://registry.yarnpkg.com/async-limiter/-/async-limiter-1.0.0.tgz";
-        sha1 = "78faed8c3d074ab81f22b4e985d79e8738f720f8";
+        name = "async-each-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/async-each/-/async-each-1.0.2.tgz";
+        sha1 = "8b8a7ca2a658f927e9f307d6d1a42f4199f0f735";
       };
     }
 
     {
-      name = "async-2.6.0.tgz";
+      name = "async-limiter-1.0.0.tgz";
       path = fetchurl {
-        name = "async-2.6.0.tgz";
-        url  = "https://registry.yarnpkg.com/async/-/async-2.6.0.tgz";
-        sha1 = "61a29abb6fcc026fea77e56d1c6ec53a795951f4";
+        name = "async-limiter-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/async-limiter/-/async-limiter-1.0.0.tgz";
+        sha1 = "78faed8c3d074ab81f22b4e985d79e8738f720f8";
       };
     }
 
@@ -281,15 +245,6 @@
       };
     }
 
-    {
-      name = "aws-sign2-0.6.0.tgz";
-      path = fetchurl {
-        name = "aws-sign2-0.6.0.tgz";
-        url  = "https://registry.yarnpkg.com/aws-sign2/-/aws-sign2-0.6.0.tgz";
-        sha1 = "14342dd38dbcc94d0e5b87d763cd63612c0e794f";
-      };
-    }
-
     {
       name = "aws-sign2-0.7.0.tgz";
       path = fetchurl {
@@ -371,15 +326,6 @@
       };
     }
 
-    {
-      name = "binstall-1.2.0.tgz";
-      path = fetchurl {
-        name = "binstall-1.2.0.tgz";
-        url  = "http://registry.npmjs.org/binstall/-/binstall-1.2.0.tgz";
-        sha1 = "6b2c0f580b9e3c607f50ef7a22a54ce9fdc8d933";
-      };
-    }
-
     {
       name = "binwrap-0.2.0.tgz";
       path = fetchurl {
@@ -389,15 +335,6 @@
       };
     }
 
-    {
-      name = "bl-1.1.2.tgz";
-      path = fetchurl {
-        name = "bl-1.1.2.tgz";
-        url  = "https://registry.yarnpkg.com/bl/-/bl-1.1.2.tgz";
-        sha1 = "fdca871a99713aa00d19e3bbba41c44787a65398";
-      };
-    }
-
     {
       name = "block-stream-0.0.9.tgz";
       path = fetchurl {
@@ -425,15 +362,6 @@
       };
     }
 
-    {
-      name = "boom-2.10.1.tgz";
-      path = fetchurl {
-        name = "boom-2.10.1.tgz";
-        url  = "https://registry.yarnpkg.com/boom/-/boom-2.10.1.tgz";
-        sha1 = "39c8918ceff5799f83f9492a848f625add0c766f";
-      };
-    }
-
     {
       name = "boom-4.3.1.tgz";
       path = fetchurl {
@@ -461,15 +389,6 @@
       };
     }
 
-    {
-      name = "braces-1.8.5.tgz";
-      path = fetchurl {
-        name = "braces-1.8.5.tgz";
-        url  = "https://registry.yarnpkg.com/braces/-/braces-1.8.5.tgz";
-        sha1 = "ba77962e12dff969d6b76711e914b737857bf6a7";
-      };
-    }
-
     {
       name = "braces-2.3.2.tgz";
       path = fetchurl {
@@ -533,15 +452,6 @@
       };
     }
 
-    {
-      name = "caseless-0.11.0.tgz";
-      path = fetchurl {
-        name = "caseless-0.11.0.tgz";
-        url  = "https://registry.yarnpkg.com/caseless/-/caseless-0.11.0.tgz";
-        sha1 = "715b96ea9841593cc33067923f5ec60ebda4f7d7";
-      };
-    }
-
     {
       name = "caseless-0.12.0.tgz";
       path = fetchurl {
@@ -588,20 +498,20 @@
     }
 
     {
-      name = "chokidar-1.6.0.tgz";
+      name = "chokidar-2.0.4.tgz";
       path = fetchurl {
-        name = "chokidar-1.6.0.tgz";
-        url  = "https://registry.yarnpkg.com/chokidar/-/chokidar-1.6.0.tgz";
-        sha1 = "90c32ad4802901d7713de532dc284e96a63ad058";
+        name = "chokidar-2.0.4.tgz";
+        url  = "https://registry.yarnpkg.com/chokidar/-/chokidar-2.0.4.tgz";
+        sha1 = "356ff4e2b0e8e43e322d18a372460bbcf3accd26";
       };
     }
 
     {
-      name = "chokidar-2.0.4.tgz";
+      name = "chokidar-2.1.2.tgz";
       path = fetchurl {
-        name = "chokidar-2.0.4.tgz";
-        url  = "https://registry.yarnpkg.com/chokidar/-/chokidar-2.0.4.tgz";
-        sha1 = "356ff4e2b0e8e43e322d18a372460bbcf3accd26";
+        name = "chokidar-2.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/chokidar/-/chokidar-2.1.2.tgz";
+        sha1 = "9c23ea40b01638439e0513864d362aeacc5ad058";
       };
     }
 
@@ -839,15 +749,6 @@
       };
     }
 
-    {
-      name = "cryptiles-2.0.5.tgz";
-      path = fetchurl {
-        name = "cryptiles-2.0.5.tgz";
-        url  = "https://registry.yarnpkg.com/cryptiles/-/cryptiles-2.0.5.tgz";
-        sha1 = "3bdfecdc608147c1c67202fa291e7dca59eaa3b8";
-      };
-    }
-
     {
       name = "cryptiles-3.1.2.tgz";
       path = fetchurl {
@@ -1011,11 +912,11 @@
     }
 
     {
-      name = "elm-analyse-0.15.1.tgz";
+      name = "elm-analyse-0.16.2.tgz";
       path = fetchurl {
-        name = "elm-analyse-0.15.1.tgz";
-        url  = "https://registry.yarnpkg.com/elm-analyse/-/elm-analyse-0.15.1.tgz";
-        sha1 = "80e4f97addfa2095293578210a9abe7a71d870be";
+        name = "elm-analyse-0.16.2.tgz";
+        url  = "https://registry.yarnpkg.com/elm-analyse/-/elm-analyse-0.16.2.tgz";
+        sha1 = "266245a443d2a37ce4bb9396fafde14784015b9d";
       };
     }
 
@@ -1029,20 +930,29 @@
     }
 
     {
-      name = "elm-test-0.18.12.tgz";
+      name = "elm-test-0.19.0-rev6.tgz";
       path = fetchurl {
-        name = "elm-test-0.18.12.tgz";
-        url  = "https://registry.yarnpkg.com/elm-test/-/elm-test-0.18.12.tgz";
-        sha1 = "8586a056980eb383fd35ad2ef2b74a6ee4c410f7";
+        name = "elm-test-0.19.0-rev6.tgz";
+        url  = "https://registry.yarnpkg.com/elm-test/-/elm-test-0.19.0-rev6.tgz";
+        sha1 = "75ce658936b43c5b033bc2db490445c6f96f021e";
       };
     }
 
     {
-      name = "elm-0.18.0.tgz";
+      name = "elm-0.19.0-bugfix6.tgz";
       path = fetchurl {
-        name = "elm-0.18.0.tgz";
-        url  = "https://registry.yarnpkg.com/elm/-/elm-0.18.0.tgz";
-        sha1 = "919b8309cd939dfe2ff9d252d961b6c89509b970";
+        name = "elm-0.19.0-bugfix6.tgz";
+        url  = "https://registry.yarnpkg.com/elm/-/elm-0.19.0-bugfix6.tgz";
+        sha1 = "ebba8a9a57346b0abf96f36231df51999d9ecc53";
+      };
+    }
+
+    {
+      name = "elmi-to-json-0.19.1.tgz";
+      path = fetchurl {
+        name = "elmi-to-json-0.19.1.tgz";
+        url  = "https://registry.yarnpkg.com/elmi-to-json/-/elmi-to-json-0.19.1.tgz";
+        sha1 = "0711ed958dd7cc405a4f620b4ec21b6060f86cda";
       };
     }
 
@@ -1100,15 +1010,6 @@
       };
     }
 
-    {
-      name = "expand-brackets-0.1.5.tgz";
-      path = fetchurl {
-        name = "expand-brackets-0.1.5.tgz";
-        url  = "https://registry.yarnpkg.com/expand-brackets/-/expand-brackets-0.1.5.tgz";
-        sha1 = "df07284e342a807cd733ac5af72411e581d1177b";
-      };
-    }
-
     {
       name = "expand-brackets-2.1.4.tgz";
       path = fetchurl {
@@ -1118,15 +1019,6 @@
       };
     }
 
-    {
-      name = "expand-range-1.8.2.tgz";
-      path = fetchurl {
-        name = "expand-range-1.8.2.tgz";
-        url  = "https://registry.yarnpkg.com/expand-range/-/expand-range-1.8.2.tgz";
-        sha1 = "a299effd335fe2721ebae8e257ec79644fc85337";
-      };
-    }
-
     {
       name = "express-ws-2.0.0.tgz";
       path = fetchurl {
@@ -1181,15 +1073,6 @@
       };
     }
 
-    {
-      name = "extglob-0.3.2.tgz";
-      path = fetchurl {
-        name = "extglob-0.3.2.tgz";
-        url  = "https://registry.yarnpkg.com/extglob/-/extglob-0.3.2.tgz";
-        sha1 = "2e18ff3d2f49ab2765cec9023f011daa8d8349a1";
-      };
-    }
-
     {
       name = "extglob-2.0.4.tgz";
       path = fetchurl {
@@ -1235,24 +1118,6 @@
       };
     }
 
-    {
-      name = "filename-regex-2.0.1.tgz";
-      path = fetchurl {
-        name = "filename-regex-2.0.1.tgz";
-        url  = "https://registry.yarnpkg.com/filename-regex/-/filename-regex-2.0.1.tgz";
-        sha1 = "c1c4b9bee3e09725ddb106b75c1e301fe2f18b26";
-      };
-    }
-
-    {
-      name = "fill-range-2.2.4.tgz";
-      path = fetchurl {
-        name = "fill-range-2.2.4.tgz";
-        url  = "https://registry.yarnpkg.com/fill-range/-/fill-range-2.2.4.tgz";
-        sha1 = "eb1e773abb056dcd8df2bfdf6af59b8b3a936565";
-      };
-    }
-
     {
       name = "fill-range-4.0.0.tgz";
       path = fetchurl {
@@ -1272,11 +1137,11 @@
     }
 
     {
-      name = "find-elm-dependencies-1.0.2.tgz";
+      name = "find-elm-dependencies-2.0.1.tgz";
       path = fetchurl {
-        name = "find-elm-dependencies-1.0.2.tgz";
-        url  = "https://registry.yarnpkg.com/find-elm-dependencies/-/find-elm-dependencies-1.0.2.tgz";
-        sha1 = "737adc0ce34dfde0c3bf85f568658555329e4953";
+        name = "find-elm-dependencies-2.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/find-elm-dependencies/-/find-elm-dependencies-2.0.1.tgz";
+        sha1 = "802e4e58379ad7ee7f30e048f8695ab732cf8132";
       };
     }
 
@@ -1334,15 +1199,6 @@
       };
     }
 
-    {
-      name = "for-own-0.1.5.tgz";
-      path = fetchurl {
-        name = "for-own-0.1.5.tgz";
-        url  = "https://registry.yarnpkg.com/for-own/-/for-own-0.1.5.tgz";
-        sha1 = "5265c681a4f294dabbf17c9509b6763aa84510ce";
-      };
-    }
-
     {
       name = "forever-agent-0.6.1.tgz";
       path = fetchurl {
@@ -1352,24 +1208,6 @@
       };
     }
 
-    {
-      name = "form-data-1.0.1.tgz";
-      path = fetchurl {
-        name = "form-data-1.0.1.tgz";
-        url  = "https://registry.yarnpkg.com/form-data/-/form-data-1.0.1.tgz";
-        sha1 = "ae315db9a4907fa065502304a66d7733475ee37c";
-      };
-    }
-
-    {
-      name = "form-data-2.1.4.tgz";
-      path = fetchurl {
-        name = "form-data-2.1.4.tgz";
-        url  = "https://registry.yarnpkg.com/form-data/-/form-data-2.1.4.tgz";
-        sha1 = "33c183acf193276ecaa98143a69e94bfee1750d1";
-      };
-    }
-
     {
       name = "form-data-2.3.2.tgz";
       path = fetchurl {
@@ -1442,15 +1280,6 @@
       };
     }
 
-    {
-      name = "fsevents-1.1.2.tgz";
-      path = fetchurl {
-        name = "fsevents-1.1.2.tgz";
-        url  = "https://registry.yarnpkg.com/fsevents/-/fsevents-1.1.2.tgz";
-        sha1 = "3282b713fb3ad80ede0e9fcf4611b5aa6fc033f4";
-      };
-    }
-
     {
       name = "fsevents-1.2.4.tgz";
       path = fetchurl {
@@ -1461,11 +1290,11 @@
     }
 
     {
-      name = "fstream-ignore-1.0.5.tgz";
+      name = "fsevents-1.2.7.tgz";
       path = fetchurl {
-        name = "fstream-ignore-1.0.5.tgz";
-        url  = "https://registry.yarnpkg.com/fstream-ignore/-/fstream-ignore-1.0.5.tgz";
-        sha1 = "9c31dae34767018fe1d249b24dada67d092da105";
+        name = "fsevents-1.2.7.tgz";
+        url  = "https://registry.yarnpkg.com/fsevents/-/fsevents-1.2.7.tgz";
+        sha1 = "4851b664a3783e52003b3c66eb0eee1074933aa4";
       };
     }
 
@@ -1487,24 +1316,6 @@
       };
     }
 
-    {
-      name = "generate-function-2.0.0.tgz";
-      path = fetchurl {
-        name = "generate-function-2.0.0.tgz";
-        url  = "https://registry.yarnpkg.com/generate-function/-/generate-function-2.0.0.tgz";
-        sha1 = "6858fe7c0969b7d4e9093337647ac79f60dfbe74";
-      };
-    }
-
-    {
-      name = "generate-object-property-1.2.0.tgz";
-      path = fetchurl {
-        name = "generate-object-property-1.2.0.tgz";
-        url  = "https://registry.yarnpkg.com/generate-object-property/-/generate-object-property-1.2.0.tgz";
-        sha1 = "9c0e1c40308ce804f4783618b937fa88f99d50d0";
-      };
-    }
-
     {
       name = "get-caller-file-1.0.3.tgz";
       path = fetchurl {
@@ -1541,24 +1352,6 @@
       };
     }
 
-    {
-      name = "glob-base-0.3.0.tgz";
-      path = fetchurl {
-        name = "glob-base-0.3.0.tgz";
-        url  = "https://registry.yarnpkg.com/glob-base/-/glob-base-0.3.0.tgz";
-        sha1 = "dbb164f6221b1c0b1ccf82aea328b497df0ea3c4";
-      };
-    }
-
-    {
-      name = "glob-parent-2.0.0.tgz";
-      path = fetchurl {
-        name = "glob-parent-2.0.0.tgz";
-        url  = "https://registry.yarnpkg.com/glob-parent/-/glob-parent-2.0.0.tgz";
-        sha1 = "81383d72db054fcccf5336daa902f182f6edbb28";
-      };
-    }
-
     {
       name = "glob-parent-3.1.0.tgz";
       path = fetchurl {
@@ -1569,20 +1362,20 @@
     }
 
     {
-      name = "glob-7.1.2.tgz";
+      name = "glob-7.1.1.tgz";
       path = fetchurl {
-        name = "glob-7.1.2.tgz";
-        url  = "https://registry.yarnpkg.com/glob/-/glob-7.1.2.tgz";
-        sha1 = "c19c9df9a028702d678612384a6552404c636d15";
+        name = "glob-7.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/glob/-/glob-7.1.1.tgz";
+        sha1 = "805211df04faaf1c63a3600306cdf5ade50b2ec8";
       };
     }
 
     {
-      name = "glob-7.1.3.tgz";
+      name = "glob-7.1.2.tgz";
       path = fetchurl {
-        name = "glob-7.1.3.tgz";
-        url  = "https://registry.yarnpkg.com/glob/-/glob-7.1.3.tgz";
-        sha1 = "3960832d3f1574108342dafd3a67b332c0969df1";
+        name = "glob-7.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/glob/-/glob-7.1.2.tgz";
+        sha1 = "c19c9df9a028702d678612384a6552404c636d15";
       };
     }
 
@@ -1604,15 +1397,6 @@
       };
     }
 
-    {
-      name = "har-schema-1.0.5.tgz";
-      path = fetchurl {
-        name = "har-schema-1.0.5.tgz";
-        url  = "https://registry.yarnpkg.com/har-schema/-/har-schema-1.0.5.tgz";
-        sha1 = "d263135f43307c02c602afc8fe95970c0151369e";
-      };
-    }
-
     {
       name = "har-schema-2.0.0.tgz";
       path = fetchurl {
@@ -1622,24 +1406,6 @@
       };
     }
 
-    {
-      name = "har-validator-2.0.6.tgz";
-      path = fetchurl {
-        name = "har-validator-2.0.6.tgz";
-        url  = "https://registry.yarnpkg.com/har-validator/-/har-validator-2.0.6.tgz";
-        sha1 = "cdcbc08188265ad119b6a5a7c8ab70eecfb5d27d";
-      };
-    }
-
-    {
-      name = "har-validator-4.2.1.tgz";
-      path = fetchurl {
-        name = "har-validator-4.2.1.tgz";
-        url  = "https://registry.yarnpkg.com/har-validator/-/har-validator-4.2.1.tgz";
-        sha1 = "33481d0f1bbff600dd203d75812a6a5fba002e2a";
-      };
-    }
-
     {
       name = "har-validator-5.0.3.tgz";
       path = fetchurl {
@@ -1730,15 +1496,6 @@
       };
     }
 
-    {
-      name = "hawk-3.1.3.tgz";
-      path = fetchurl {
-        name = "hawk-3.1.3.tgz";
-        url  = "https://registry.yarnpkg.com/hawk/-/hawk-3.1.3.tgz";
-        sha1 = "078444bd7c1640b0fe540d2c9b73d59678e8e1c4";
-      };
-    }
-
     {
       name = "hawk-6.0.2.tgz";
       path = fetchurl {
@@ -1748,15 +1505,6 @@
       };
     }
 
-    {
-      name = "hoek-2.16.3.tgz";
-      path = fetchurl {
-        name = "hoek-2.16.3.tgz";
-        url  = "https://registry.yarnpkg.com/hoek/-/hoek-2.16.3.tgz";
-        sha1 = "20bb7403d3cea398e91dc4710a8ff1b8274a25ed";
-      };
-    }
-
     {
       name = "hoek-4.2.1.tgz";
       path = fetchurl {
@@ -1784,15 +1532,6 @@
       };
     }
 
-    {
-      name = "http-signature-1.1.1.tgz";
-      path = fetchurl {
-        name = "http-signature-1.1.1.tgz";
-        url  = "https://registry.yarnpkg.com/http-signature/-/http-signature-1.1.1.tgz";
-        sha1 = "df72e267066cd0ac67fb76adf8e134a8fbcf91bf";
-      };
-    }
-
     {
       name = "http-signature-1.2.0.tgz";
       path = fetchurl {
@@ -1955,24 +1694,6 @@
       };
     }
 
-    {
-      name = "is-dotfile-1.0.3.tgz";
-      path = fetchurl {
-        name = "is-dotfile-1.0.3.tgz";
-        url  = "https://registry.yarnpkg.com/is-dotfile/-/is-dotfile-1.0.3.tgz";
-        sha1 = "a6a2f32ffd2dfb04f5ca25ecd0f6b83cf798a1e1";
-      };
-    }
-
-    {
-      name = "is-equal-shallow-0.1.3.tgz";
-      path = fetchurl {
-        name = "is-equal-shallow-0.1.3.tgz";
-        url  = "https://registry.yarnpkg.com/is-equal-shallow/-/is-equal-shallow-0.1.3.tgz";
-        sha1 = "2238098fc221de0bcfa5d9eac4c45d638aa1c534";
-      };
-    }
-
     {
       name = "is-extendable-0.1.1.tgz";
       path = fetchurl {
@@ -1991,15 +1712,6 @@
       };
     }
 
-    {
-      name = "is-extglob-1.0.0.tgz";
-      path = fetchurl {
-        name = "is-extglob-1.0.0.tgz";
-        url  = "https://registry.yarnpkg.com/is-extglob/-/is-extglob-1.0.0.tgz";
-        sha1 = "ac468177c4943405a092fc8f29760c6ffc6206c0";
-      };
-    }
-
     {
       name = "is-extglob-2.1.1.tgz";
       path = fetchurl {
@@ -2027,15 +1739,6 @@
       };
     }
 
-    {
-      name = "is-glob-2.0.1.tgz";
-      path = fetchurl {
-        name = "is-glob-2.0.1.tgz";
-        url  = "https://registry.yarnpkg.com/is-glob/-/is-glob-2.0.1.tgz";
-        sha1 = "d096f926a3ded5600f3fdfd91198cb0888c2d863";
-      };
-    }
-
     {
       name = "is-glob-3.1.0.tgz";
       path = fetchurl {
@@ -2054,33 +1757,6 @@
       };
     }
 
-    {
-      name = "is-my-ip-valid-1.0.0.tgz";
-      path = fetchurl {
-        name = "is-my-ip-valid-1.0.0.tgz";
-        url  = "https://registry.yarnpkg.com/is-my-ip-valid/-/is-my-ip-valid-1.0.0.tgz";
-        sha1 = "7b351b8e8edd4d3995d4d066680e664d94696824";
-      };
-    }
-
-    {
-      name = "is-my-json-valid-2.17.2.tgz";
-      path = fetchurl {
-        name = "is-my-json-valid-2.17.2.tgz";
-        url  = "https://registry.yarnpkg.com/is-my-json-valid/-/is-my-json-valid-2.17.2.tgz";
-        sha1 = "6b2103a288e94ef3de5cf15d29dd85fc4b78d65c";
-      };
-    }
-
-    {
-      name = "is-number-2.1.0.tgz";
-      path = fetchurl {
-        name = "is-number-2.1.0.tgz";
-        url  = "https://registry.yarnpkg.com/is-number/-/is-number-2.1.0.tgz";
-        sha1 = "01fcbbb393463a548f2f466cce16dece49db908f";
-      };
-    }
-
     {
       name = "is-number-3.0.0.tgz";
       path = fetchurl {
@@ -2090,15 +1766,6 @@
       };
     }
 
-    {
-      name = "is-number-4.0.0.tgz";
-      path = fetchurl {
-        name = "is-number-4.0.0.tgz";
-        url  = "https://registry.yarnpkg.com/is-number/-/is-number-4.0.0.tgz";
-        sha1 = "0026e37f5454d73e356dfe6564699867c6a7f0ff";
-      };
-    }
-
     {
       name = "is-plain-object-2.0.4.tgz";
       path = fetchurl {
@@ -2108,33 +1775,6 @@
       };
     }
 
-    {
-      name = "is-posix-bracket-0.1.1.tgz";
-      path = fetchurl {
-        name = "is-posix-bracket-0.1.1.tgz";
-        url  = "https://registry.yarnpkg.com/is-posix-bracket/-/is-posix-bracket-0.1.1.tgz";
-        sha1 = "3334dc79774368e92f016e6fbc0a88f5cd6e6bc4";
-      };
-    }
-
-    {
-      name = "is-primitive-2.0.0.tgz";
-      path = fetchurl {
-        name = "is-primitive-2.0.0.tgz";
-        url  = "https://registry.yarnpkg.com/is-primitive/-/is-primitive-2.0.0.tgz";
-        sha1 = "207bab91638499c07b2adf240a41a87210034575";
-      };
-    }
-
-    {
-      name = "is-property-1.0.2.tgz";
-      path = fetchurl {
-        name = "is-property-1.0.2.tgz";
-        url  = "https://registry.yarnpkg.com/is-property/-/is-property-1.0.2.tgz";
-        sha1 = "57fe1c4e48474edd65b09911f26b1cd4095dda84";
-      };
-    }
-
     {
       name = "is-stream-1.1.0.tgz";
       path = fetchurl {
@@ -2162,6 +1802,15 @@
       };
     }
 
+    {
+      name = "is-wsl-1.1.0.tgz";
+      path = fetchurl {
+        name = "is-wsl-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-wsl/-/is-wsl-1.1.0.tgz";
+        sha1 = "1f16e4aa22b04d1336b66188a66af3c600c3a66d";
+      };
+    }
+
     {
       name = "isarray-1.0.0.tgz";
       path = fetchurl {
@@ -2243,15 +1892,6 @@
       };
     }
 
-    {
-      name = "json-stable-stringify-1.0.1.tgz";
-      path = fetchurl {
-        name = "json-stable-stringify-1.0.1.tgz";
-        url  = "https://registry.yarnpkg.com/json-stable-stringify/-/json-stable-stringify-1.0.1.tgz";
-        sha1 = "9a759d39c5f2ff503fd5300646ed445f88c4f9af";
-      };
-    }
-
     {
       name = "json-stringify-safe-5.0.1.tgz";
       path = fetchurl {
@@ -2270,24 +1910,6 @@
       };
     }
 
-    {
-      name = "jsonify-0.0.0.tgz";
-      path = fetchurl {
-        name = "jsonify-0.0.0.tgz";
-        url  = "https://registry.yarnpkg.com/jsonify/-/jsonify-0.0.0.tgz";
-        sha1 = "2c74b6ee41d93ca51b7b5aaee8f503631d252a73";
-      };
-    }
-
-    {
-      name = "jsonpointer-4.0.1.tgz";
-      path = fetchurl {
-        name = "jsonpointer-4.0.1.tgz";
-        url  = "https://registry.yarnpkg.com/jsonpointer/-/jsonpointer-4.0.1.tgz";
-        sha1 = "4fd92cb34e0e9db3c89c8622ecf51f9b978c6cb9";
-      };
-    }
-
     {
       name = "jsprim-1.4.1.tgz";
       path = fetchurl {
@@ -2396,24 +2018,6 @@
       };
     }
 
-    {
-      name = "lodash-4.13.1.tgz";
-      path = fetchurl {
-        name = "lodash-4.13.1.tgz";
-        url  = "http://registry.npmjs.org/lodash/-/lodash-4.13.1.tgz";
-        sha1 = "83e4b10913f48496d4d16fec4a560af2ee744b68";
-      };
-    }
-
-    {
-      name = "lodash-4.14.2.tgz";
-      path = fetchurl {
-        name = "lodash-4.14.2.tgz";
-        url  = "http://registry.npmjs.org/lodash/-/lodash-4.14.2.tgz";
-        sha1 = "bbccce6373a400fbfd0a8c67ca42f6d1ef416432";
-      };
-    }
-
     {
       name = "lodash-4.17.10.tgz";
       path = fetchurl {
@@ -2424,11 +2028,11 @@
     }
 
     {
-      name = "lodash-4.17.5.tgz";
+      name = "lodash-4.17.11.tgz";
       path = fetchurl {
-        name = "lodash-4.17.5.tgz";
-        url  = "https://registry.yarnpkg.com/lodash/-/lodash-4.17.5.tgz";
-        sha1 = "99a92d65c0272debe8c96b6057bc8fbfa3bed511";
+        name = "lodash-4.17.11.tgz";
+        url  = "https://registry.yarnpkg.com/lodash/-/lodash-4.17.11.tgz";
+        sha1 = "b39ea6229ef607ecd89e2c8df12536891cac9b8d";
       };
     }
 
@@ -2459,15 +2063,6 @@
       };
     }
 
-    {
-      name = "math-random-1.0.1.tgz";
-      path = fetchurl {
-        name = "math-random-1.0.1.tgz";
-        url  = "https://registry.yarnpkg.com/math-random/-/math-random-1.0.1.tgz";
-        sha1 = "8b3aac588b8a66e4975e3cdea67f7bb329601fac";
-      };
-    }
-
     {
       name = "media-typer-0.3.0.tgz";
       path = fetchurl {
@@ -2504,15 +2099,6 @@
       };
     }
 
-    {
-      name = "micromatch-2.3.11.tgz";
-      path = fetchurl {
-        name = "micromatch-2.3.11.tgz";
-        url  = "https://registry.yarnpkg.com/micromatch/-/micromatch-2.3.11.tgz";
-        sha1 = "86677c97d1720b363431d04d0d15293bd38c1565";
-      };
-    }
-
     {
       name = "micromatch-3.1.10.tgz";
       path = fetchurl {
@@ -2730,11 +2316,11 @@
     }
 
     {
-      name = "node-elm-compiler-4.3.3.tgz";
+      name = "node-elm-compiler-5.0.3.tgz";
       path = fetchurl {
-        name = "node-elm-compiler-4.3.3.tgz";
-        url  = "https://registry.yarnpkg.com/node-elm-compiler/-/node-elm-compiler-4.3.3.tgz";
-        sha1 = "44e48e8679876bf2f5bd8820dd15734ff3a28caf";
+        name = "node-elm-compiler-5.0.3.tgz";
+        url  = "https://registry.yarnpkg.com/node-elm-compiler/-/node-elm-compiler-5.0.3.tgz";
+        sha1 = "69ffe02c0db4948c4ad9a4f91f8e45b0840c7943";
       };
     }
 
@@ -2747,24 +2333,6 @@
       };
     }
 
-    {
-      name = "node-pre-gyp-0.6.39.tgz";
-      path = fetchurl {
-        name = "node-pre-gyp-0.6.39.tgz";
-        url  = "https://registry.yarnpkg.com/node-pre-gyp/-/node-pre-gyp-0.6.39.tgz";
-        sha1 = "c00e96860b23c0e1420ac7befc5044e1d78d8649";
-      };
-    }
-
-    {
-      name = "node-uuid-1.4.8.tgz";
-      path = fetchurl {
-        name = "node-uuid-1.4.8.tgz";
-        url  = "https://registry.yarnpkg.com/node-uuid/-/node-uuid-1.4.8.tgz";
-        sha1 = "b040eb0923968afabf8d32fb1f17f1167fdab907";
-      };
-    }
-
     {
       name = "node-watch-0.5.5.tgz";
       path = fetchurl {
@@ -2792,6 +2360,15 @@
       };
     }
 
+    {
+      name = "normalize-path-3.0.0.tgz";
+      path = fetchurl {
+        name = "normalize-path-3.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/normalize-path/-/normalize-path-3.0.0.tgz";
+        sha1 = "0dcd69ff23a1c9b11fd0978316644a0388216a65";
+      };
+    }
+
     {
       name = "normalize-range-0.1.2.tgz";
       path = fetchurl {
@@ -2900,15 +2477,6 @@
       };
     }
 
-    {
-      name = "object.omit-2.0.1.tgz";
-      path = fetchurl {
-        name = "object.omit-2.0.1.tgz";
-        url  = "https://registry.yarnpkg.com/object.omit/-/object.omit-2.0.1.tgz";
-        sha1 = "1a9c744829f39dbb858c76ca3579ae2a54ebd1fa";
-      };
-    }
-
     {
       name = "object.pick-1.3.0.tgz";
       path = fetchurl {
@@ -2937,11 +2505,11 @@
     }
 
     {
-      name = "open-0.0.5.tgz";
+      name = "opn-5.4.0.tgz";
       path = fetchurl {
-        name = "open-0.0.5.tgz";
-        url  = "https://registry.yarnpkg.com/open/-/open-0.0.5.tgz";
-        sha1 = "42c3e18ec95466b6bf0dc42f3a2945c3f0cad8fc";
+        name = "opn-5.4.0.tgz";
+        url  = "https://registry.yarnpkg.com/opn/-/opn-5.4.0.tgz";
+        sha1 = "cb545e7aab78562beb11aa3bfabc7042e1761035";
       };
     }
 
@@ -3026,15 +2594,6 @@
       };
     }
 
-    {
-      name = "parse-glob-3.0.4.tgz";
-      path = fetchurl {
-        name = "parse-glob-3.0.4.tgz";
-        url  = "https://registry.yarnpkg.com/parse-glob/-/parse-glob-3.0.4.tgz";
-        sha1 = "b2c376cfb11f35513badd173ef0bb6e3a388391c";
-      };
-    }
-
     {
       name = "parseurl-1.3.2.tgz";
       path = fetchurl {
@@ -3098,15 +2657,6 @@
       };
     }
 
-    {
-      name = "performance-now-0.2.0.tgz";
-      path = fetchurl {
-        name = "performance-now-0.2.0.tgz";
-        url  = "https://registry.yarnpkg.com/performance-now/-/performance-now-0.2.0.tgz";
-        sha1 = "33ef30c5c77d4ea21c5a53869d91b56d8f2555e5";
-      };
-    }
-
     {
       name = "performance-now-2.1.0.tgz";
       path = fetchurl {
@@ -3116,24 +2666,6 @@
       };
     }
 
-    {
-      name = "pinkie-promise-2.0.1.tgz";
-      path = fetchurl {
-        name = "pinkie-promise-2.0.1.tgz";
-        url  = "https://registry.yarnpkg.com/pinkie-promise/-/pinkie-promise-2.0.1.tgz";
-        sha1 = "2135d6dfa7a358c069ac9b178776288228450ffa";
-      };
-    }
-
-    {
-      name = "pinkie-2.0.4.tgz";
-      path = fetchurl {
-        name = "pinkie-2.0.4.tgz";
-        url  = "https://registry.yarnpkg.com/pinkie/-/pinkie-2.0.4.tgz";
-        sha1 = "72556b80cfa0d48a974e80e77248e80ed4f7f870";
-      };
-    }
-
     {
       name = "posix-character-classes-0.1.1.tgz";
       path = fetchurl {
@@ -3161,15 +2693,6 @@
       };
     }
 
-    {
-      name = "preserve-0.2.0.tgz";
-      path = fetchurl {
-        name = "preserve-0.2.0.tgz";
-        url  = "https://registry.yarnpkg.com/preserve/-/preserve-0.2.0.tgz";
-        sha1 = "815ed1f6ebc65926f865b310c0713bcb3315ce4b";
-      };
-    }
-
     {
       name = "process-nextick-args-1.0.7.tgz";
       path = fetchurl {
@@ -3188,15 +2711,6 @@
       };
     }
 
-    {
-      name = "promise-7.1.1.tgz";
-      path = fetchurl {
-        name = "promise-7.1.1.tgz";
-        url  = "https://registry.yarnpkg.com/promise/-/promise-7.1.1.tgz";
-        sha1 = "489654c692616b8aa55b0724fa809bb7db49c5bf";
-      };
-    }
-
     {
       name = "promise-7.3.1.tgz";
       path = fetchurl {
@@ -3260,33 +2774,6 @@
       };
     }
 
-    {
-      name = "qs-6.2.3.tgz";
-      path = fetchurl {
-        name = "qs-6.2.3.tgz";
-        url  = "https://registry.yarnpkg.com/qs/-/qs-6.2.3.tgz";
-        sha1 = "1cfcb25c10a9b2b483053ff39f5dfc9233908cfe";
-      };
-    }
-
-    {
-      name = "qs-6.3.2.tgz";
-      path = fetchurl {
-        name = "qs-6.3.2.tgz";
-        url  = "https://registry.yarnpkg.com/qs/-/qs-6.3.2.tgz";
-        sha1 = "e75bd5f6e268122a2a0e0bda630b2550c166502c";
-      };
-    }
-
-    {
-      name = "qs-6.4.0.tgz";
-      path = fetchurl {
-        name = "qs-6.4.0.tgz";
-        url  = "https://registry.yarnpkg.com/qs/-/qs-6.4.0.tgz";
-        sha1 = "13e26d28ad6b0ffaa91312cd3bf708ed351e7233";
-      };
-    }
-
     {
       name = "qs-6.5.2.tgz";
       path = fetchurl {
@@ -3296,15 +2783,6 @@
       };
     }
 
-    {
-      name = "randomatic-3.1.0.tgz";
-      path = fetchurl {
-        name = "randomatic-3.1.0.tgz";
-        url  = "https://registry.yarnpkg.com/randomatic/-/randomatic-3.1.0.tgz";
-        sha1 = "36f2ca708e9e567f5ed2ec01949026d50aa10116";
-      };
-    }
-
     {
       name = "range-parser-1.2.0.tgz";
       path = fetchurl {
@@ -3368,15 +2846,6 @@
       };
     }
 
-    {
-      name = "regex-cache-0.4.4.tgz";
-      path = fetchurl {
-        name = "regex-cache-0.4.4.tgz";
-        url  = "https://registry.yarnpkg.com/regex-cache/-/regex-cache-0.4.4.tgz";
-        sha1 = "75bdc58a2a1496cec48a12835bc54c8d562336dd";
-      };
-    }
-
     {
       name = "regex-not-1.0.2.tgz";
       path = fetchurl {
@@ -3432,38 +2901,11 @@
     }
 
     {
-      name = "request-2.74.0.tgz";
-      path = fetchurl {
-        name = "request-2.74.0.tgz";
-        url  = "https://registry.yarnpkg.com/request/-/request-2.74.0.tgz";
-        sha1 = "7693ca768bbb0ea5c8ce08c084a45efa05b892ab";
-      };
-    }
-
-    {
-      name = "request-2.79.0.tgz";
-      path = fetchurl {
-        name = "request-2.79.0.tgz";
-        url  = "http://registry.npmjs.org/request/-/request-2.79.0.tgz";
-        sha1 = "4dfe5bf6be8b8cdc37fcf93e04b65577722710de";
-      };
-    }
-
-    {
-      name = "request-2.81.0.tgz";
-      path = fetchurl {
-        name = "request-2.81.0.tgz";
-        url  = "https://registry.yarnpkg.com/request/-/request-2.81.0.tgz";
-        sha1 = "c6928946a0e06c5f8d6f8a9333469ffda46298a0";
-      };
-    }
-
-    {
-      name = "request-2.83.0.tgz";
+      name = "request-2.88.0.tgz";
       path = fetchurl {
-        name = "request-2.83.0.tgz";
-        url  = "https://registry.yarnpkg.com/request/-/request-2.83.0.tgz";
-        sha1 = "ca0b65da02ed62935887808e6f510381034e3356";
+        name = "request-2.88.0.tgz";
+        url  = "https://registry.yarnpkg.com/request/-/request-2.88.0.tgz";
+        sha1 = "9c2fca4f7d35b592efe57c7f0a55e81052124fef";
       };
     }
 
@@ -3476,15 +2918,6 @@
       };
     }
 
-    {
-      name = "request-2.88.0.tgz";
-      path = fetchurl {
-        name = "request-2.88.0.tgz";
-        url  = "https://registry.yarnpkg.com/request/-/request-2.88.0.tgz";
-        sha1 = "9c2fca4f7d35b592efe57c7f0a55e81052124fef";
-      };
-    }
-
     {
       name = "require-directory-2.1.1.tgz";
       path = fetchurl {
@@ -3710,15 +3143,6 @@
       };
     }
 
-    {
-      name = "sntp-1.0.9.tgz";
-      path = fetchurl {
-        name = "sntp-1.0.9.tgz";
-        url  = "https://registry.yarnpkg.com/sntp/-/sntp-1.0.9.tgz";
-        sha1 = "6541184cc90aeea6c6e7b35e2659082443c66198";
-      };
-    }
-
     {
       name = "sntp-2.1.0.tgz";
       path = fetchurl {
@@ -3962,15 +3386,6 @@
       };
     }
 
-    {
-      name = "tar-pack-3.4.1.tgz";
-      path = fetchurl {
-        name = "tar-pack-3.4.1.tgz";
-        url  = "https://registry.yarnpkg.com/tar-pack/-/tar-pack-3.4.1.tgz";
-        sha1 = "e1dbc03a9b9d3ba07e896ad027317eb679a10a1f";
-      };
-    }
-
     {
       name = "tar-2.2.1.tgz";
       path = fetchurl {
@@ -4097,15 +3512,6 @@
       };
     }
 
-    {
-      name = "tunnel-agent-0.4.3.tgz";
-      path = fetchurl {
-        name = "tunnel-agent-0.4.3.tgz";
-        url  = "https://registry.yarnpkg.com/tunnel-agent/-/tunnel-agent-0.4.3.tgz";
-        sha1 = "6373db76909fe570e08d73583365ed828a74eeeb";
-      };
-    }
-
     {
       name = "tweetnacl-0.14.5.tgz";
       path = fetchurl {
@@ -4142,15 +3548,6 @@
       };
     }
 
-    {
-      name = "uid-number-0.0.6.tgz";
-      path = fetchurl {
-        name = "uid-number-0.0.6.tgz";
-        url  = "https://registry.yarnpkg.com/uid-number/-/uid-number-0.0.6.tgz";
-        sha1 = "0ea10e8035e8eb5b8e4449f06da1c730663baa81";
-      };
-    }
-
     {
       name = "ultron-1.0.2.tgz";
       path = fetchurl {
@@ -4214,6 +3611,15 @@
       };
     }
 
+    {
+      name = "upath-1.1.2.tgz";
+      path = fetchurl {
+        name = "upath-1.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/upath/-/upath-1.1.2.tgz";
+        sha1 = "3db658600edaeeccbe6db5e684d67ee8c2acd068";
+      };
+    }
+
     {
       name = "urix-0.1.0.tgz";
       path = fetchurl {
@@ -4251,20 +3657,20 @@
     }
 
     {
-      name = "uuid-3.3.2.tgz";
+      name = "uuid-3.2.1.tgz";
       path = fetchurl {
-        name = "uuid-3.3.2.tgz";
-        url  = "https://registry.yarnpkg.com/uuid/-/uuid-3.3.2.tgz";
-        sha1 = "1b4af4955eb3077c501c23872fc6513811587131";
+        name = "uuid-3.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/uuid/-/uuid-3.2.1.tgz";
+        sha1 = "12c528bb9d58d0b9265d9a2f6f0fe8be17ff1f14";
       };
     }
 
     {
-      name = "uuid-3.2.1.tgz";
+      name = "uuid-3.3.2.tgz";
       path = fetchurl {
-        name = "uuid-3.2.1.tgz";
-        url  = "https://registry.yarnpkg.com/uuid/-/uuid-3.2.1.tgz";
-        sha1 = "12c528bb9d58d0b9265d9a2f6f0fe8be17ff1f14";
+        name = "uuid-3.3.2.tgz";
+        url  = "https://registry.yarnpkg.com/uuid/-/uuid-3.3.2.tgz";
+        sha1 = "1b4af4955eb3077c501c23872fc6513811587131";
       };
     }
 
diff --git a/pkgs/development/tools/continuous-integration/concourse/default.nix b/pkgs/development/tools/continuous-integration/concourse/default.nix
index 2b398f2c3a3a..a652c7841574 100644
--- a/pkgs/development/tools/continuous-integration/concourse/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/default.nix
@@ -8,13 +8,13 @@
 
 let
 
-  version = "5.0.0";
+  version = "5.0.2-pre";
 
   src = fetchFromGitHub {
     repo = "concourse";
     owner = "concourse";
-    rev = "v${version}";
-    sha256 = "0srnfawisvpisypiklhjbnfm8ppnx9g221vg23wi7vrpsk7bzin7";
+    rev = "6c13d21d0efc407a12eb03196b1c3533e34e494d"; #"v${version}";
+    sha256 = "1rd2j7lffwgcbg0yi4vjb3z5xrfs9g36db4i719l9d973qkwfxx1";
   };
 
   main-asset = callPackage ./assets/main {
@@ -23,9 +23,6 @@ let
 
   resources = import ./assets/resources { inherit callPackage fly; };
 
-  # TODO: Set this
-  worker_vesion = "";
-
   mkResourcesDir = callPackage ./assets/resources/make-resource-dir.nix {};
 
   resourceDir = mkResourcesDir resources;
diff --git a/pkgs/development/tools/continuous-integration/concourse/deps.nix b/pkgs/development/tools/continuous-integration/concourse/deps.nix
index 5ccec37b9f97..9bc99351938c 100644
--- a/pkgs/development/tools/continuous-integration/concourse/deps.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/deps.nix
@@ -71,6 +71,36 @@
     };
   }
 
+  {
+    goPackagePath = "contrib.go.opencensus.io/exporter/ocagent";
+    fetch = {
+      type = "git";
+      url = "https://github.com/census-ecosystem/opencensus-go-exporter-ocagent";
+      rev = "v0.4.1";
+      sha256 = "1lqnlgbdah9321q4hg51xc0ac9vjag3iafv7z0qhlhq09aygj6vm";
+    };
+  }
+
+  {
+    goPackagePath = "git.apache.org/thrift.git";
+    fetch = {
+      type = "git";
+      url = "git.apache.org/thrift";
+      rev = "2566ecd5d999";
+      sha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/Azure/azure-sdk-for-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Azure/azure-sdk-for-go";
+      rev = "v24.0.0";
+      sha256 = "05bj1gc6z7ijrqgpgayylabkd52rs7dd8q5d4bqdcmclkahqr1sx";
+    };
+  }
+
   {
     goPackagePath = "github.com/Azure/go-ansiterm";
     fetch = {
@@ -81,6 +111,26 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/Azure/go-autorest";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Azure/go-autorest";
+      rev = "v11.2.8";
+      sha256 = "04qgygbjfvb7yxi10rs1xqwqksxfjrgayslvyzmmyjbjf1pi590l";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/BurntSushi/toml";
+    fetch = {
+      type = "git";
+      url = "https://github.com/BurntSushi/toml";
+      rev = "v0.3.1";
+      sha256 = "1fjdwwfzyzllgiwydknf1pwjvy49qxfsczqx5gz3y0izs7as99j6";
+    };
+  }
+
   {
     goPackagePath = "github.com/DataDog/datadog-go";
     fetch = {
@@ -191,6 +241,36 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/VividCortex/ewma";
+    fetch = {
+      type = "git";
+      url = "https://github.com/VividCortex/ewma";
+      rev = "v1.1.1";
+      sha256 = "14v2dy5gqchjn7k0sd6cx59ms42v681r6xz7cb1kspp4b28a74rw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/aliyun/alibaba-cloud-sdk-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/aliyun/alibaba-cloud-sdk-go";
+      rev = "5452bdb42a73";
+      sha256 = "0r87qfw4p06dkws5sqlj440xg8zn2vxcbl3sigvm8g7wr7r8677z";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/araddon/gou";
+    fetch = {
+      type = "git";
+      url = "https://github.com/araddon/gou";
+      rev = "c797efecbb61";
+      sha256 = "1s446b135rnnnnrg9prn880myyk12cckimaj8ja2fsrcgfvdhlcj";
+    };
+  }
+
   {
     goPackagePath = "github.com/armon/go-metrics";
     fetch = {
@@ -236,8 +316,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/aws/aws-sdk-go";
-      rev = "v1.17.4";
-      sha256 = "1kis7bdpqvhb6fi2y71nf7mhkmkmqvj8hlvlhaypipgdvzlvp93d";
+      rev = "v1.18.3";
+      sha256 = "0p6z7b5sys81zgbrajm8aywl93mhgbhb89zmhdqydlxx6yazz58r";
     };
   }
 
@@ -301,6 +381,36 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/boltdb/bolt";
+    fetch = {
+      type = "git";
+      url = "https://github.com/boltdb/bolt";
+      rev = "v1.3.1";
+      sha256 = "0z7j06lijfi4y30ggf2znak2zf2srv2m6c68ar712wd2ys44qb3r";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/boombuler/barcode";
+    fetch = {
+      type = "git";
+      url = "https://github.com/boombuler/barcode";
+      rev = "v1.0.0";
+      sha256 = "1fzb8wz1ny2sc78g9rm0bcm80pgwvkm2k6lmim2sb4jgm1j3sajd";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/briankassouf/jose";
+    fetch = {
+      type = "git";
+      url = "https://github.com/briankassouf/jose";
+      rev = "v0.9.1";
+      sha256 = "0fc6w0hl9n39ixpayg1j3b4nvnr06bgvhqx5mxgxcydjci5pqi8m";
+    };
+  }
+
   {
     goPackagePath = "github.com/caarlos0/env";
     fetch = {
@@ -321,6 +431,26 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/census-instrumentation/opencensus-proto";
+    fetch = {
+      type = "git";
+      url = "https://github.com/census-instrumentation/opencensus-proto";
+      rev = "v0.1.0";
+      sha256 = "1zcajqrrgx5bqk29xdfwfnhjw1rx5nhy2dlrxpd36k09a6a38mkz";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/centrify/cloud-golang-sdk";
+    fetch = {
+      type = "git";
+      url = "https://github.com/centrify/cloud-golang-sdk";
+      rev = "7c97cc6fde16";
+      sha256 = "0bkajqsglshzb7spvl238saqlyhzmkcz9p17g2md5iqmhbdzdnym";
+    };
+  }
+
   {
     goPackagePath = "github.com/charlievieth/fs";
     fetch = {
@@ -331,6 +461,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/chrismalek/oktasdk-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/chrismalek/oktasdk-go";
+      rev = "3430665dfaa0";
+      sha256 = "076rvpgy8fhqbz95l4k7j48n5ag15qqcylld84zz2apmmqlrjxky";
+    };
+  }
+
   {
     goPackagePath = "github.com/circonus-labs/circonus-gometrics";
     fetch = {
@@ -351,6 +491,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/client9/misspell";
+    fetch = {
+      type = "git";
+      url = "https://github.com/client9/misspell";
+      rev = "v0.3.4";
+      sha256 = "1vwf33wsc4la25zk9nylpbp9px3svlmldkm0bha4hp56jws4q9cs";
+    };
+  }
+
   {
     goPackagePath = "github.com/cloudfoundry/bosh-cli";
     fetch = {
@@ -391,13 +541,23 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/cockroachdb/cmux";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cockroachdb/cmux";
+      rev = "30d10be49292";
+      sha256 = "0ixif6hwcm2dpi1si5ah49dmdyy5chillz1048jpvjzwzxyfv1nx";
+    };
+  }
+
   {
     goPackagePath = "github.com/concourse/baggageclaim";
     fetch = {
       type = "git";
       url = "https://github.com/concourse/baggageclaim";
-      rev = "v1.3.5";
-      sha256 = "1ja0dax4ai62fkv1gznv9cy3mxac30r1vhazzqndv9c3p900fc4g";
+      rev = "v1.4.0";
+      sha256 = "0hn77vm74wrfjl7m25mikkhma05s7w1pg5gs4cha9kxkwkllmvrz";
     };
   }
 
@@ -406,8 +566,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/concourse/dex";
-      rev = "024cbea7e753";
-      sha256 = "1mvzg2q7rawl598n5ag72xyglblhkcnv8ksld2a75lyjwm7fs9b4";
+      rev = "0d3a1049c2d9";
+      sha256 = "1fwsb57j26zxs3pbcqpvvf8zfqhsm3lnpl2s38yl90zi1jzkpa30";
     };
   }
 
@@ -436,8 +596,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/concourse/retryhttp";
-      rev = "7ab5e29e634f";
-      sha256 = "173lpnyarh22gw5d18jimf4nk1glaiibp0ra18kby21ml5j6fn5g";
+      rev = "v1.0.1";
+      sha256 = "0xi8wmjk9y0yf6bpj5pljqpvh5fgz49ywh7vkahpqnlgs27xm44a";
     };
   }
 
@@ -471,6 +631,36 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/coreos/go-semver";
+    fetch = {
+      type = "git";
+      url = "https://github.com/coreos/go-semver";
+      rev = "v0.2.0";
+      sha256 = "1gghi5bnqj50hfxhqc1cxmynqmh2yk9ii7ab9gsm75y5cp94ymk0";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/coreos/go-systemd";
+    fetch = {
+      type = "git";
+      url = "https://github.com/coreos/go-systemd";
+      rev = "93d5ec2c7f76";
+      sha256 = "1dk0wlynab2n546yw50rgwb1j376jm8fjf9h7hsvjg1f2ank50ch";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/coreos/pkg";
+    fetch = {
+      type = "git";
+      url = "https://github.com/coreos/pkg";
+      rev = "399ea9e2e55f";
+      sha256 = "0nxbn0m7lr4dg0yrwnvlkfiyg3ndv8vdpssjx7b714nivpc6ar0y";
+    };
+  }
+
   {
     goPackagePath = "github.com/cppforlife/go-patch";
     fetch = {
@@ -491,6 +681,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/dancannon/gorethink";
+    fetch = {
+      type = "git";
+      url = "https://github.com/dancannon/gorethink";
+      rev = "v4.0.0";
+      sha256 = "01mv35mb4lc0vxvnymvnk9v5ikbzpnmk9azxv7zgiafay8jn31h1";
+    };
+  }
+
   {
     goPackagePath = "github.com/davecgh/go-spew";
     fetch = {
@@ -521,6 +721,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/dimchansky/utfbom";
+    fetch = {
+      type = "git";
+      url = "https://github.com/dimchansky/utfbom";
+      rev = "v1.1.0";
+      sha256 = "06s61wwd32fad1p8qn5blqjd5791avzb13fnqflkkg993adw49ww";
+    };
+  }
+
   {
     goPackagePath = "github.com/docker/go-connections";
     fetch = {
@@ -611,13 +821,63 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/fullsailor/pkcs7";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fullsailor/pkcs7";
+      rev = "8306686428a5";
+      sha256 = "0iqzgrb2vz9ffhfymncza5h2z5ayg93k5dxrv9b8gsf9k8p1qr1m";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gammazero/deque";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gammazero/deque";
+      rev = "f6adf94963e4";
+      sha256 = "0nmw03xhhlyrqfa2vfmcbs1jaglizsvp09zdbq6ikq06x937wk16";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gammazero/workerpool";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gammazero/workerpool";
+      rev = "86a96b5d5d92";
+      sha256 = "0fad6sdjcwb06rg7amb1dzqd9crhzl0srqwp78a3bpf3mc4vnw6v";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/garyburd/redigo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/garyburd/redigo";
+      rev = "v1.6.0";
+      sha256 = "0k88z3vmqn36msw06qlwqw7xy8blvg06wkc5a9nyhrfv5z5x9a2v";
+    };
+  }
+
   {
     goPackagePath = "github.com/ghodss/yaml";
     fetch = {
       type = "git";
       url = "https://github.com/ghodss/yaml";
-      rev = "bea76d6a4713";
-      sha256 = "1f3hpz8jgflld2z4sgkddlgv0n0az0h7k9ggkxr4byqx5aadwxdv";
+      rev = "v1.0.0";
+      sha256 = "0skwmimpy7hlh7pva2slpcplnm912rp3igs98xnqmn859kwa5v8g";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-errors/errors";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-errors/errors";
+      rev = "v1.0.1";
+      sha256 = "0rznpknk19rxkr7li6dqs52c26pjazp69lh493l4ny4sxn5922lp";
     };
   }
 
@@ -681,6 +941,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/go-stomp/stomp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-stomp/stomp";
+      rev = "v2.0.2";
+      sha256 = "1vfm7x6w2nfrrr6bciwvnyw6r1572dna8195wvs6jddp6xw01932";
+    };
+  }
+
   {
     goPackagePath = "github.com/go-test/deep";
     fetch = {
@@ -731,13 +1001,33 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/golang/groupcache";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/groupcache";
+      rev = "5b532d6fd5ef";
+      sha256 = "0ls2i4ixyd4r2556j7c5jmlligjb35gfvxknrdn2abjmcahgqd6h";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/golang/mock";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/mock";
+      rev = "v1.1.1";
+      sha256 = "0ap8wb6pdl6ccmdb43advjll2ly4sz26wsc3axw0hbrjrybybzgy";
+    };
+  }
+
   {
     goPackagePath = "github.com/golang/protobuf";
     fetch = {
       type = "git";
       url = "https://github.com/golang/protobuf";
-      rev = "v1.2.0";
-      sha256 = "0kf4b59rcbb1cchfny2dm9jyznp8ri2hsb14n8iak1q8986xa0ab";
+      rev = "v1.3.1";
+      sha256 = "15am4s4646qy6iv0g3kkqq52rzykqjhm4bf08dk0fy2r58knpsyl";
     };
   }
 
@@ -811,6 +1101,26 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/google/uuid";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/uuid";
+      rev = "v1.0.0";
+      sha256 = "1922bjrnx66692dm0rrc1ckmznsaqx920ww4jzsds3xzrwf15mqv";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/googleapis/gax-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/googleapis/gax-go";
+      rev = "v2.0.2";
+      sha256 = "0094iz2bfl1k41cz036xs7ybw0iws0a9nrvn8pjrf190gx89xggz";
+    };
+  }
+
   {
     goPackagePath = "github.com/googleapis/gnostic";
     fetch = {
@@ -821,6 +1131,26 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/gopherjs/gopherjs";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gopherjs/gopherjs";
+      rev = "0766667cb4d1";
+      sha256 = "13pfc9sxiwjky2lm1xb3i3lcisn8p6mgjk2d927l7r92ysph8dmw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gorhill/cronexpr";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gorhill/cronexpr";
+      rev = "88b0669f7d75";
+      sha256 = "0hc7xdfclp2qgkr1581jb3ckjvl34nxmqrnraci5jzmqx5av9j1r";
+    };
+  }
+
   {
     goPackagePath = "github.com/gorilla/context";
     fetch = {
@@ -891,6 +1221,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/grpc-ecosystem/grpc-gateway";
+    fetch = {
+      type = "git";
+      url = "https://github.com/grpc-ecosystem/grpc-gateway";
+      rev = "v1.5.1";
+      sha256 = "1q3l6ydf37lm6hdm9df8y385bacycj4pin1b06w7dpm6m045l3sp";
+    };
+  }
+
   {
     goPackagePath = "github.com/gtank/cryptopasta";
     fetch = {
@@ -941,6 +1281,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/hashicorp/go-gcp-common";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-gcp-common";
+      rev = "763e39302965";
+      sha256 = "0nwpzvnc5gcp0gp5vh6r2b5f3jzppcymvbl0ksrcz4kfp4bqm644";
+    };
+  }
+
   {
     goPackagePath = "github.com/hashicorp/go-hclog";
     fetch = {
@@ -1081,6 +1431,26 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/hashicorp/nomad";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/nomad";
+      rev = "v0.8.6";
+      sha256 = "1786hbgby9q3p4x28xdc06v12n8qvxqwis70mr80axb6r4kd7yqw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/raft";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/raft";
+      rev = "v1.0.0";
+      sha256 = "07j1ncgh7jrzay828whh5nic0s3jabind8x3lgsfbhjljnhmkl92";
+    };
+  }
+
   {
     goPackagePath = "github.com/hashicorp/serf";
     fetch = {
@@ -1096,8 +1466,118 @@
     fetch = {
       type = "git";
       url = "https://github.com/hashicorp/vault";
-      rev = "v0.10.4";
-      sha256 = "1f11arvj7zp8wwkvv3nn7kyga0ci8psdif6djrnzwjksskdgdbx5";
+      rev = "v1.0.1";
+      sha256 = "17gyl8hb72gwb3vy7nrp3cj9lrj0zgb8xja0bgwqpv511hg1qwwf";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-auth-alicloud";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-auth-alicloud";
+      rev = "f278a59ca3e8";
+      sha256 = "1b84hiqxyb374ygdnx9hapxnc0l02hg5cs4myi0mzbhl9nf1r8c8";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-auth-azure";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-auth-azure";
+      rev = "4c0b46069a22";
+      sha256 = "05n0m60rm9y26xq14jpvd42yn1v0nff5al1lwi1rrvg08gzkd05i";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-auth-centrify";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-auth-centrify";
+      rev = "66b0a34a58bf";
+      sha256 = "0ar2ak6ak0gyp0ygmv2kipp1wdrsn0nm7dchr0fdc30l0mkdb78y";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-auth-gcp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-auth-gcp";
+      rev = "4d63bbfe6fcf";
+      sha256 = "0yhwypwp8jid6kvyvf9ydkjvckj4xjxr863j3lr0qbzxxblwbqhd";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-auth-jwt";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-auth-jwt";
+      rev = "f428c7791733";
+      sha256 = "1lyp768qxnwz83lv42fmvdgcq1qfdnr1wa9xgfrxw1m5snsiv79v";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-auth-kubernetes";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-auth-kubernetes";
+      rev = "091d9e5d5fab";
+      sha256 = "1sl8kmh47i52c7hczmr0d6mgpwxxk7gmar9yvckzsf0cab4h4xlc";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-secrets-ad";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-secrets-ad";
+      rev = "540c0b6f1f11";
+      sha256 = "0hbjzips1h6cqpnw784q55s5jk6zkl2bdiycanhjdkxl571x6zr0";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-secrets-alicloud";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-secrets-alicloud";
+      rev = "2aee79cc5cbf";
+      sha256 = "00958j3fav51zl6fa6j93na7b8aazcqkr618z430a930qmcy6y5k";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-secrets-azure";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-secrets-azure";
+      rev = "0087bdef705a";
+      sha256 = "1zknqjj80sx56jglb0y0bsq36qg519ldr2fi5akij9rzahzd3bjy";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-secrets-gcp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-secrets-gcp";
+      rev = "d6445459e80c";
+      sha256 = "1vkc3cp4i7jp4zbzs80l5lpj5xidk264j2l21rxxa767lsmmi2df";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-secrets-gcpkms";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-secrets-gcpkms";
+      rev = "6cd991800a6d";
+      sha256 = "1dyypzqvrm57x9hf166d1ksf0f5d6f0gb6j04j6za61y1d1mqcx0";
     };
   }
 
@@ -1181,6 +1661,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/jeffchao/backoff";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jeffchao/backoff";
+      rev = "9d7fd7aa17f2";
+      sha256 = "1ahlhbrf4kvi3l6n5z5lhx033wfprb3zikpc4mg1kl53fwrp9yb7";
+    };
+  }
+
   {
     goPackagePath = "github.com/jefferai/jsonx";
     fetch = {
@@ -1231,6 +1721,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/jtolds/gls";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jtolds/gls";
+      rev = "v4.2.1";
+      sha256 = "1vm37pvn0k4r6d3m620swwgama63laz8hhj3pyisdhxwam4m2g1h";
+    };
+  }
+
   {
     goPackagePath = "github.com/juju/ratelimit";
     fetch = {
@@ -1352,32 +1852,32 @@
   }
 
   {
-    goPackagePath = "github.com/mattn/go-colorable";
+    goPackagePath = "github.com/mattbaird/elastigo";
     fetch = {
       type = "git";
-      url = "https://github.com/mattn/go-colorable";
-      rev = "v0.1.1";
-      sha256 = "0l640974j804c1yyjfgyxqlsivz0yrzmbql4mhcw2azryigkp08p";
+      url = "https://github.com/mattbaird/elastigo";
+      rev = "2fe47fd29e4b";
+      sha256 = "049gq6qindnah2cl7x19vxcmhngp1d7az696d9frh2lyd0m447w2";
     };
   }
 
   {
-    goPackagePath = "github.com/mattn/go-isatty";
+    goPackagePath = "github.com/mattn/go-colorable";
     fetch = {
       type = "git";
-      url = "https://github.com/mattn/go-isatty";
-      rev = "v0.0.5";
-      sha256 = "114d5xm8rfxplzd7nxz97gfngb4bhqy102szl084d1afcxsvm4aa";
+      url = "https://github.com/mattn/go-colorable";
+      rev = "v0.1.1";
+      sha256 = "0l640974j804c1yyjfgyxqlsivz0yrzmbql4mhcw2azryigkp08p";
     };
   }
 
   {
-    goPackagePath = "github.com/mattn/go-runewidth";
+    goPackagePath = "github.com/mattn/go-isatty";
     fetch = {
       type = "git";
-      url = "https://github.com/mattn/go-runewidth";
-      rev = "v0.0.3";
-      sha256 = "0lc39b6xrxv7h3v3y1kgz49cgi5qxwlygs715aam6ba35m48yi7g";
+      url = "https://github.com/mattn/go-isatty";
+      rev = "v0.0.7";
+      sha256 = "1i77aq4gf9as03m8fpfh8fq49n4z9j7548blrcsidm1xhslzk5xd";
     };
   }
 
@@ -1386,8 +1886,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/mattn/go-sqlite3";
-      rev = "3fb7a0e792ed";
-      sha256 = "170h61ml95i55w6s6f9pm19s6z3ayi1pp5jwv0jc6qn1l8pz14sp";
+      rev = "v1.10.0";
+      sha256 = "1zmz6asplixfihxhj11spgfs0v3xzb3nv0hlq6n6zsg781ni31xx";
     };
   }
 
@@ -1411,13 +1911,23 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/michaelklishin/rabbit-hole";
+    fetch = {
+      type = "git";
+      url = "https://github.com/michaelklishin/rabbit-hole";
+      rev = "v1.4.0";
+      sha256 = "0xndwvah3f7r5g4dsbqvqckhsxkjqb3vjfdqs9mx0wnhz031yjjq";
+    };
+  }
+
   {
     goPackagePath = "github.com/miekg/dns";
     fetch = {
       type = "git";
       url = "https://github.com/miekg/dns";
-      rev = "v1.1.4";
-      sha256 = "17apnm7q5v7bhmpvrk3rbi0gjqk8z3cwkm90q1dfzrfvbvp71z5d";
+      rev = "v1.1.6";
+      sha256 = "0i8cl1f6y2iwgcnd70yx5fdlpmx4ygjin4jmaz3dri14phpadmkw";
     };
   }
 
@@ -1451,6 +1961,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/mitchellh/hashstructure";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/hashstructure";
+      rev = "v1.0.0";
+      sha256 = "0zgl5c03ip2yzkb9b7fq9ml08i7j8prgd46ha1fcg8c6r7k9xl3i";
+    };
+  }
+
   {
     goPackagePath = "github.com/mitchellh/mapstructure";
     fetch = {
@@ -1516,8 +2036,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/onsi/ginkgo";
-      rev = "v1.7.0";
-      sha256 = "14wgpdrvpc35rdz3859bz53sc1g4vpr1fysy15wy3ff9gmqs14yg";
+      rev = "v1.8.0";
+      sha256 = "1326s5fxgasdpz1qqwrw4n5p3k0vz44msnyz14knrhlw5l97lx33";
     };
   }
 
@@ -1526,8 +2046,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/onsi/gomega";
-      rev = "v1.4.3";
-      sha256 = "1c8rqg5i2hz3snmq7s41yar1zjnzilb0fyiyhkg83v97afcfx79v";
+      rev = "v1.5.0";
+      sha256 = "1n7i4hksdgv410m43v2sw14bl5vy59dkp6nlw5l76nibbh37syr9";
     };
   }
 
@@ -1561,6 +2081,36 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/opentracing/opentracing-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/opentracing/opentracing-go";
+      rev = "v1.0.2";
+      sha256 = "0i0ghg94dg8lk05mw5n23983wq04yjvkjmdkc9z5y1f3508938h9";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/openzipkin/zipkin-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/openzipkin/zipkin-go";
+      rev = "v0.1.1";
+      sha256 = "0kd5yc4117dlqc80v0f29kb2l8nrx2da9c03ljns5n8hynnjgb27";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/ory-am/common";
+    fetch = {
+      type = "git";
+      url = "https://github.com/ory-am/common";
+      rev = "v0.4.0";
+      sha256 = "0wz8vakcbvp11z842y9yfp0g27277bj6skhdv48jsdmf27bbg8m3";
+    };
+  }
+
   {
     goPackagePath = "github.com/ory/dockertest";
     fetch = {
@@ -1591,6 +2141,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/pborman/uuid";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pborman/uuid";
+      rev = "v1.2.0";
+      sha256 = "0f146yjqwx2mr110kl8scjhqd08hys7vr5z0d0a3lskb6yy22gfg";
+    };
+  }
+
   {
     goPackagePath = "github.com/peterbourgon/diskv";
     fetch = {
@@ -1611,6 +2171,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/pierrec/lz4";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pierrec/lz4";
+      rev = "v2.0.5";
+      sha256 = "0y5rh7z01zycd59nnjpkqq0ydyjmcg9j1xw15q1i600l9j9g617p";
+    };
+  }
+
   {
     goPackagePath = "github.com/pkg/errors";
     fetch = {
@@ -1646,8 +2216,18 @@
     fetch = {
       type = "git";
       url = "https://github.com/pquerna/cachecontrol";
-      rev = "c97913dcbd76";
-      sha256 = "084vvmlfzk2hv3lbsv7lzqijnh3c5raiz4plk06z6rj5kc92pzjg";
+      rev = "1555304b9b35";
+      sha256 = "0nr3p9pms6jmr2s44vy2s22q1d3v6xns2kzsvkq2gg1rkx6c1hc9";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/pquerna/otp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pquerna/otp";
+      rev = "v1.1.0";
+      sha256 = "0qlcka83sx49sjn4ry7mdj9yj17za534sa1cydchkd4whwwmripb";
     };
   }
 
@@ -1721,6 +2301,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/samuel/go-zookeeper";
+    fetch = {
+      type = "git";
+      url = "https://github.com/samuel/go-zookeeper";
+      rev = "c4fab1ac1bec";
+      sha256 = "0i7mxg9hz8ymglq2xcwwswy1pvcr53qd57lzcdlf3d5bjki73a4w";
+    };
+  }
+
   {
     goPackagePath = "github.com/satori/go.uuid";
     fetch = {
@@ -1746,8 +2336,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/sirupsen/logrus";
-      rev = "v1.3.0";
-      sha256 = "0ib7k8cwxn53dyxd3af1g81z018n77n6q64pm4miznirf7c2c9gk";
+      rev = "v1.4.0";
+      sha256 = "1y1qjcg19z7q9sy32rhc148kdql2aw7xkcm9d6r1blrl0mdgpx0w";
     };
   }
 
@@ -1761,6 +2351,26 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/smartystreets/assertions";
+    fetch = {
+      type = "git";
+      url = "https://github.com/smartystreets/assertions";
+      rev = "b6c0e53d7304";
+      sha256 = "0f3ds1l8myncx5kk8z3xh8ipcrnlvvrq7fd3rpd95syqf1rbvkh1";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/smartystreets/goconvey";
+    fetch = {
+      type = "git";
+      url = "https://github.com/smartystreets/goconvey";
+      rev = "a17d461953aa";
+      sha256 = "1942lhpv7c16dq27wjj2cjxsgra5lpsnxn52a9zvj8d0nip8nhq6";
+    };
+  }
+
   {
     goPackagePath = "github.com/spf13/cobra";
     fetch = {
@@ -1791,6 +2401,16 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/streadway/amqp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/streadway/amqp";
+      rev = "30f8ed68076e";
+      sha256 = "0kjlvay59n7zpy4g7hzdgbzgzq9fsvbfzf0snr7makcysvr1bjiq";
+    };
+  }
+
   {
     goPackagePath = "github.com/stretchr/objx";
     fetch = {
@@ -1841,6 +2461,26 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/ugorji/go/codec";
+    fetch = {
+      type = "git";
+      url = "https://github.com/ugorji/go";
+      rev = "772ced7fd4c2";
+      sha256 = "0c60ff976g6291p1p1rhwa0q30ss1wa6fd5m8p3wrzmwwf42wbfp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/vbauerster/mpb/v4";
+    fetch = {
+      type = "git";
+      url = "https://github.com/vbauerster/mpb";
+      rev = "v4.6.1-0.20190319154207-3a6acfe12ac6";
+      sha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
+    };
+  }
+
   {
     goPackagePath = "github.com/vito/go-interact";
     fetch = {
@@ -1881,13 +2521,33 @@
     };
   }
 
+  {
+    goPackagePath = "github.com/xiang90/probing";
+    fetch = {
+      type = "git";
+      url = "https://github.com/xiang90/probing";
+      rev = "43a291ad63a2";
+      sha256 = "1z22ms16j5j42775mf31isanwx2pwr1d8wqw8006dczjv36qnz5i";
+    };
+  }
+
+  {
+    goPackagePath = "go.opencensus.io";
+    fetch = {
+      type = "git";
+      url = "https://github.com/census-instrumentation/opencensus-go";
+      rev = "v0.18.1-0.20181204023538-aab39bd6a98b";
+      sha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
+    };
+  }
+
   {
     goPackagePath = "golang.org/x/crypto";
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/crypto";
-      rev = "057139ce5d2b";
-      sha256 = "0h19cfxvcmv5x2q9m4v2hi9rrs4pz78rwijmq75c2xf9gga4w1d9";
+      rev = "a1f597ede03a";
+      sha256 = "0yiczljll72ip2vkxgd6052rhpaba37a68vf6si3v8s8s3g870lc";
     };
   }
 
@@ -1896,8 +2556,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/lint";
-      rev = "1baf3a9d7d67";
-      sha256 = "0aql4lb9cf2kcb9jx90bvpp9chrmic2y3fwfvdq76hq2qvr4818d";
+      rev = "c67002cb31c3";
+      sha256 = "0gymbggskjmphqxqcx4s0vnlcz7mygbix0vhwcwv5r67c0bf6765";
     };
   }
 
@@ -1906,8 +2566,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/net";
-      rev = "d26f9f9a57f3";
-      sha256 = "0yr4y5laqxprfd0lq93c9c64i6h6hvwfg1cyx837h8b85088c51v";
+      rev = "9f648a60d977";
+      sha256 = "068rmlw008f5x3ch9g4rkv0bknwj59k88xpz5nhs95vrci2rv7p2";
     };
   }
 
@@ -1916,8 +2576,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/oauth2";
-      rev = "d2e6202438be";
-      sha256 = "0wbn75fd10485nb93bm4kqldqifdim5xqy4v7r5sdvimvf3fyhn7";
+      rev = "d668ce993890";
+      sha256 = "17m8d02fazil0dwvk33vpwvsb91asgbmmpqy05751csrfqhhdqna";
     };
   }
 
@@ -1926,8 +2586,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/sync";
-      rev = "37e7f081c4d4";
-      sha256 = "1bb0mw6ckb1k7z8v3iil2qlqwfj408fvvp8m1cik2b46p7snyjhm";
+      rev = "e225da77a7e6";
+      sha256 = "0bh3583smcfw6jw3w6lp0za93rz7hpxfdz8vhxng75b7a6vdlw4p";
     };
   }
 
@@ -1936,8 +2596,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/sys";
-      rev = "a9d3bda3a223";
-      sha256 = "1w45zc13xrjzl19s1sx74r5mg3lf2z2nm13wygcdq5r5pyjlhdz9";
+      rev = "a2f829d7f35f";
+      sha256 = "031g5il9q66d4z5vjrhqj135jy2vl1chb3kihyp5l339kkrsknwi";
     };
   }
 
@@ -1956,8 +2616,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/time";
-      rev = "fbb02b2291d2";
-      sha256 = "0jjqcv6rzihlgg4i797q80g1f6ch5diz2kxqh6488gwkb6nds4h4";
+      rev = "85acf8d2951c";
+      sha256 = "0yqnxsrarjk4qkda8kcxzmk7y90kkkxzx9iwryzrk7bzs87ky3xc";
     };
   }
 
@@ -1966,8 +2626,18 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/tools";
-      rev = "a2dc47679d30";
-      sha256 = "1jsg05bkyr3qs5s05n9qsdp1lb2xzpjjajs7w7pr9wr553hfscw3";
+      rev = "bf090417da8b";
+      sha256 = "1n3xp56k4k3lj06rx7587wr5gnwg0148nvwx6ch0g7ar02hh94hw";
+    };
+  }
+
+  {
+    goPackagePath = "google.golang.org/api";
+    fetch = {
+      type = "git";
+      url = "https://code.googlesource.com/google-api-go-client";
+      rev = "v0.1.0";
+      sha256 = "1az6n10i35ls13wry20nnm5afzr3j3s391nia8ghgx5vfskgzn56";
     };
   }
 
@@ -1976,8 +2646,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/golang/appengine";
-      rev = "267c27e74922";
-      sha256 = "02ipvy617ivmdl1yrlphnfhjd4g2mrcbdggnh902zj0zb1wwrmdk";
+      rev = "v1.4.0";
+      sha256 = "06zl7w4sxgdq2pl94wy9ncii6h0z3szl4xpqds0sv3b3wbdlhbnn";
     };
   }
 
@@ -1986,8 +2656,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/google/go-genproto";
-      rev = "411e09b969b1";
-      sha256 = "1hkmlw5gaypwjqv25c2s3i3dsdg9fsi2iychx9bf9n0rzqmi0hjz";
+      rev = "bd9b4fb69e2f";
+      sha256 = "14fkjsh7gl80y79mm3846mp0rl2zg4fjs7s9gwg529wr0c2vjl3y";
     };
   }
 
@@ -1996,8 +2666,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/grpc/grpc-go";
-      rev = "0e8b58d22f34";
-      sha256 = "099vj3h0impgs0nrfp83ksbgfpj607ixa8gglh3i13x6nszdh10d";
+      rev = "v1.19.0";
+      sha256 = "1znqwpj7ix3dpzx4zch0q70sdl3z5lvbb7v3q4i8sf8kas3yv71v";
     };
   }
 
@@ -2006,8 +2676,8 @@
     fetch = {
       type = "git";
       url = "https://gopkg.in/asn1-ber.v1";
-      rev = "4e86f4367175";
-      sha256 = "13p8s74kzklb5lklfpxwxb78rknihawv1civ4s9bfqx565010fwk";
+      rev = "f715ec2f112d";
+      sha256 = "00ixms8x3lrhywbvq5v2sagcqsxa1pcnlk17dp5lnwckv3xg4psb";
     };
   }
 
@@ -2022,12 +2692,12 @@
   }
 
   {
-    goPackagePath = "gopkg.in/cheggaaa/pb.v1";
+    goPackagePath = "gopkg.in/fatih/pool.v2";
     fetch = {
       type = "git";
-      url = "https://gopkg.in/cheggaaa/pb.v1";
-      rev = "v1.0.27";
-      sha256 = "1f995nsqgi0r4qc16nmxlbdxc536hkfwa5k9xb8ypz8d6jlkihag";
+      url = "https://gopkg.in/fatih/pool.v2";
+      rev = "v2.0.0";
+      sha256 = "0dxsq7058w47d6ynbwjlfgnwcf5bf1q7m23dsgljd01sd8ilrq9x";
     };
   }
 
@@ -2041,6 +2711,16 @@
     };
   }
 
+  {
+    goPackagePath = "gopkg.in/gorethink/gorethink.v4";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/gorethink/gorethink.v4";
+      rev = "v4.1.0";
+      sha256 = "03d5z984pxpvly9x2xfmbjinfi017y3k9rjsx48g88hqxkypwkgd";
+    };
+  }
+
   {
     goPackagePath = "gopkg.in/inf.v0";
     fetch = {
@@ -2071,13 +2751,23 @@
     };
   }
 
+  {
+    goPackagePath = "gopkg.in/ory-am/dockertest.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/ory-am/dockertest.v2";
+      rev = "v2.2.3";
+      sha256 = "035b9vi7xcvnc3mx87x4bswmp36nakw8nplfvanw8pyzg20c65hy";
+    };
+  }
+
   {
     goPackagePath = "gopkg.in/square/go-jose.v2";
     fetch = {
       type = "git";
       url = "https://gopkg.in/square/go-jose.v2";
-      rev = "v2.1.8";
-      sha256 = "13j9w236sv10rr1bqg3d4kfv0pgjqsjdpy50zk9adkn3dl08dlzz";
+      rev = "v2.3.0";
+      sha256 = "0wi4bqqg9589sna0b21a0srkmaa0qqxdlpzaqhijqy512zglbih3";
     };
   }
 
@@ -2111,6 +2801,16 @@
     };
   }
 
+  {
+    goPackagePath = "honnef.co/go/tools";
+    fetch = {
+      type = "git";
+      url = "https://github.com/dominikh/go-tools";
+      rev = "c2f93a96b099";
+      sha256 = "07lg29aiap80ca9f201jzng9vjr168cv3qmvjmbd7v5pmww9kmr8";
+    };
+  }
+
   {
     goPackagePath = "k8s.io/api";
     fetch = {
@@ -2150,4 +2850,14 @@
       sha256 = "1n9j08dwnj77iflzj047hrk0zg6nh1m4a5pljjdsvvf3xgka54pz";
     };
   }
+
+  {
+    goPackagePath = "layeh.com/radius";
+    fetch = {
+      type = "git";
+      url = "https://github.com/layeh/radius";
+      rev = "d3a4fc175dc9";
+      sha256 = "1ifn61m61ig9ifmqhgcgrhq4dy18mp94k5ynhif7fvpw56iq25a8";
+    };
+  }
 ]
