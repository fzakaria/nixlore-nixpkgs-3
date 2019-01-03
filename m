From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Elm: automate packaging with elm2nix
Date: Thu, 03 Jan 2019 16:38:01 +0000
Message-ID: <53326.patch.6da4584acf44@nixpkgs.nixlore.dev>
In-Reply-To: <53326@nixpkgs.nixlore.dev>
References: <53326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53326/commits/6da4584acf4478b04457d57f3881b3aca7d3f7b6
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rewrite documentation
- automate whole process into update.sh
- remove all legacy snippets
---
 doc/package-notes.xml                         |  18 ++---
 pkgs/development/compilers/elm/README.md      |  24 +++++++
 pkgs/development/compilers/elm/default.nix    |  54 +--------------
 pkgs/development/compilers/elm/elm2nix.rb     |  26 --------
 .../compilers/elm/packages/elm-elm.nix        |  50 --------------
 .../compilers/elm/packages/elm-srcs.nix       |  62 ++++++++++++++++++
 .../compilers/elm/packages/elm.nix            |   1 +
 pkgs/development/compilers/elm/update.sh      |   9 ++-
 pkgs/development/compilers/elm/versions.dat   | Bin 83377 -> 94810 bytes
 9 files changed, 104 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/development/compilers/elm/README.md
 delete mode 100755 pkgs/development/compilers/elm/elm2nix.rb
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-elm.nix
 create mode 100644 pkgs/development/compilers/elm/packages/elm-srcs.nix

diff --git a/doc/package-notes.xml b/doc/package-notes.xml
index 803d343aa096..e23593107d8d 100644
--- a/doc/package-notes.xml
+++ b/doc/package-notes.xml
@@ -307,23 +307,19 @@ packageOverrides = pkgs: {
 </screen>
   </para>
  </section>
+
  <section xml:id="sec-elm">
   <title>Elm</title>
 
   <para>
-   The Nix expressions for Elm reside in
-   <filename>pkgs/development/compilers/elm</filename>. They are generated
-   automatically by <command>update-elm.rb</command> script. One should specify
-   versions of Elm packages inside the script, clear the
-   <filename>packages</filename> directory and run the script from inside it.
-   <literal>elm-reactor</literal> is special because it also has Elm package
-   dependencies. The process is not automated very much for now -- you should
-   get the <literal>elm-reactor</literal> source tree (e.g. with
-   <command>nix-shell</command>) and run <command>elm2nix.rb</command> inside
-   it. Place the resulting <filename>package.nix</filename> file into
-   <filename>packages/elm-reactor-elm.nix</filename>.
+   To update Elm compiler, see <filename>nixpkgs/pkgs/development/compilers/elm/README.md</filename>.
+  </para>
+
+  <para>
+   To package Elm applications, <link xlink:href="https://github.com/hercules-ci/elm2nix#elm2nix">read about elm2nix</link>.
   </para>
  </section>
+
  <section xml:id="sec-shell-helpers">
   <title>Interactive shell helpers</title>
 
diff --git a/pkgs/development/compilers/elm/README.md b/pkgs/development/compilers/elm/README.md
new file mode 100644
index 000000000000..f0254d0f9547
--- /dev/null
+++ b/pkgs/development/compilers/elm/README.md
@@ -0,0 +1,24 @@
+# To update Elm:
+
+Modify revision in ./update.sh and run it
+
+# Notes about the build process:
+
+The elm binary embeds a piece of pre-compiled elm code, used by 'elm
+reactor'. This means that the build process for 'elm' effectively
+executes 'elm make'. that in turn expects to retrieve the elm
+dependencies of that code (elm/core, etc.) from
+package.elm-lang.org, as well as a cached bit of metadata
+(versions.dat).
+
+The makeDotElm function lets us retrieve these dependencies in the
+standard nix way. we have to copy them in (rather than symlink) and
+make them writable because the elm compiler writes other .dat files
+alongside the source code. versions.dat was produced during an
+impure build of this same code; the build complains that it can't
+update this cache, but continues past that warning.
+
+Finally, we set ELM_HOME to point to these pre-fetched artifacts so
+that the default of ~/.elm isn't used.
+
+More: https://blog.hercules-ci.com/elm/2019/01/03/elm2nix-0.1/
diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 47a0d459a93d..3c8ae70981e6 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -2,54 +2,6 @@
 , haskell, nodejs
 , fetchurl, fetchpatch, makeWrapper, git }:
 
-# To update:
-
-# 1) Modify ./update.sh and run it
-
-# 2) to generate versions.dat:
-# 2.1) git clone https://github.com/elm/compiler.git
-# 2.2) cd compiler
-# 2.3) cabal2nix --shell . | sed 's/"default",/"ghc822",/' > shell.nix
-# 2.4) nix-shell
-# 2.5) mkdir .elm
-# 2.6) export ELM_HOME=$(pwd)/.elm
-# 2.7) cabal build
-# 2.8) cp .elm/0.19.0/package/versions.dat ...
-
-# 3) generate a template for elm-elm.nix with:
-# (
-#   echo "{";
-#   jq '.dependencies | .direct, .indirect | to_entries | .[] | { (.key) : { version : .value, sha256:  "" } } ' \
-#   < ui/browser/elm.json \
-#   | sed 's/:/ =/' \
-#   | sed 's/^[{}]//' \
-#   | sed -E 's/(["}]),?$/\1;/' \
-#   | sed -E 's/"(version|sha256)"/\1/' \
-#   | grep -v '^$';
-#   echo "}"
-# )
-#
-# ... then fill in the sha256s
-
-# Notes:
-
-# the elm binary embeds a piece of pre-compiled elm code, used by 'elm
-# reactor'. this means that the build process for 'elm' effectively
-# executes 'elm make'. that in turn expects to retrieve the elm
-# dependencies of that code (elm/core, etc.) from
-# package.elm-lang.org, as well as a cached bit of metadata
-# (versions.dat).
-
-# the makeDotElm function lets us retrieve these dependencies in the
-# standard nix way. we have to copy them in (rather than symlink) and
-# make them writable because the elm compiler writes other .dat files
-# alongside the source code. versions.dat was produced during an
-# impure build of this same code; the build complains that it can't
-# update this cache, but continues past that warning.
-
-# finally, we set ELM_HOME to point to these pre-fetched artifacts so
-# that the default of ~/.elm isn't used.
-
 let
   fetchElmDeps = import ./fetchElmDeps.nix { inherit stdenv lib fetchurl; };
   hsPkgs = haskell.packages.ghc822.override {
@@ -58,8 +10,8 @@ let
             elm = overrideCabal (self.callPackage ./packages/elm.nix { }) (drv: {
               # sadly with parallelism most of the time breaks compilation
               enableParallelBuilding = false;
-              preConfigure = fetchElmDeps {
-                elmPackages = (import ./packages/elm-elm.nix);
+              preConfigure = self.fetchElmDeps {
+                elmPackages = (import ./packages/elm-srcs.nix);
                 versionsDat = ./versions.dat;
               };
               buildTools = drv.buildTools or [] ++ [ makeWrapper ];
@@ -75,8 +27,6 @@ let
               '';
             });
 
-
-
             /*
             The elm-format expression is updated via a script in the https://github.com/avh4/elm-format repo:
             `pacakge/nix/build.sh`
diff --git a/pkgs/development/compilers/elm/elm2nix.rb b/pkgs/development/compilers/elm/elm2nix.rb
deleted file mode 100755
index fab5551ca158..000000000000
--- a/pkgs/development/compilers/elm/elm2nix.rb
+++ /dev/null
@@ -1,26 +0,0 @@
-#!/usr/bin/env ruby
-
-require 'json'
-
-system("elm-package install -y")
-depsSrc = JSON.parse(File.read("elm-stuff/exact-dependencies.json"))
-deps = Hash[ depsSrc.map { |pkg, ver|
-  url = "https://github.com/#{pkg}/archive/#{ver}.tar.gz"
-  sha256 = `nix-prefetch-url #{url}`
-
-  [ pkg, { version: ver,
-           sha256: sha256.strip
-         }
-  ]
-} ]
-
-File.open("package.nix", 'w') do |file|
-  file.puts "{"
-    for pkg, info in deps
-      file.puts "  \"#{pkg}\" = {"
-      file.puts "    version = \"#{info[:version]}\";"
-      file.puts "    sha256 = \"#{info[:sha256]}\";"
-      file.puts "  };"
-    end
-  file.puts "}"
-end
diff --git a/pkgs/development/compilers/elm/packages/elm-elm.nix b/pkgs/development/compilers/elm/packages/elm-elm.nix
deleted file mode 100644
index a38e21daa06d..000000000000
--- a/pkgs/development/compilers/elm/packages/elm-elm.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  "elm/browser" = {
-    version = "1.0.0";
-    sha256 = "1apmvyax93nvmagwj00y16zx10kfv640cxpi64xgqbgy7d2wphy4";
-  };
-  "elm/core" = {
-    version = "1.0.0";
-    sha256 = "10kr86h4v5h4p0586q406a5wbl8xvr1jyrf6097zp2wb8sv21ylw";
-  };
-  "elm/html" = {
-    version = "1.0.0";
-    sha256 = "1n3gpzmpqqdsldys4ipgyl1zacn0kbpc3g4v3hdpiyfjlgh8bf3k";
-  };
-  "elm/http" = {
-    version = "1.0.0";
-    sha256 = "1igmm89ialzrjib1j8xagkxalq1x2gj4l0hfxcd66mpwmvg7psl8";
-  };
-  "elm/json" = {
-    version = "1.0.0";
-    sha256 = "1g0hafkqf2q633r7ir9wxpb1lnlzskhpsyi0h5bkzj0gl072zfnb";
-  };
-  "elm/project-metadata-utils" = {
-    version = "1.0.0";
-    sha256 = "1d4rd4grrnbdvj9gf00h7dr6hbkjzawgkzpizfrkp1z1pyr3mvq9";
-  };
-  "elm/svg" = {
-    version = "1.0.0";
-    sha256 = "08x0v8p9wm699jjmsnbq69pxv3jh60j4f6fg7y6hyr7xxj85y390";
-  };
-  "elm-explorations/markdown" = {
-    version = "1.0.0";
-    sha256 = "0k3110ixa4wwf3vkkdplagwah9ypr965qxr1y147rnsc1xsxmr6y";
-  };
-  "elm/parser" = {
-    version = "1.0.0";
-    sha256 = "0k4zlq30lrvawqvzwbvsl0hrmwf9s832mb41z7fdspm4549dj7wc";
-  };
-  "elm/time" = {
-    version = "1.0.0";
-    sha256 = "0vch7i86vn0x8b850w1p69vplll1bnbkp8s383z7pinyg94cm2z1";
-  };
-  "elm/url" = {
-    version = "1.0.0";
-    sha256 = "0av8x5syid40sgpl5vd7pry2rq0q4pga28b4yykn9gd9v12rs3l4";
-  };
-  "elm/virtual-dom" = {
-    version = "1.0.0";
-    sha256 = "0hm8g92h7z39km325dlnhk8n00nlyjkqp3r3jppr37k2k13md6aq";
-  };
-}
diff --git a/pkgs/development/compilers/elm/packages/elm-srcs.nix b/pkgs/development/compilers/elm/packages/elm-srcs.nix
new file mode 100644
index 000000000000..e1f941626dd7
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-srcs.nix
@@ -0,0 +1,62 @@
+{
+
+      "elm-explorations/markdown" = {
+        sha256 = "0k3110ixa4wwf3vkkdplagwah9ypr965qxr1y147rnsc1xsxmr6y";
+        version = "1.0.0";
+      };
+
+      "elm/json" = {
+        sha256 = "1g0hafkqf2q633r7ir9wxpb1lnlzskhpsyi0h5bkzj0gl072zfnb";
+        version = "1.0.0";
+      };
+
+      "elm/html" = {
+        sha256 = "1n3gpzmpqqdsldys4ipgyl1zacn0kbpc3g4v3hdpiyfjlgh8bf3k";
+        version = "1.0.0";
+      };
+
+      "elm/svg" = {
+        sha256 = "08x0v8p9wm699jjmsnbq69pxv3jh60j4f6fg7y6hyr7xxj85y390";
+        version = "1.0.0";
+      };
+
+      "elm/project-metadata-utils" = {
+        sha256 = "1d4rd4grrnbdvj9gf00h7dr6hbkjzawgkzpizfrkp1z1pyr3mvq9";
+        version = "1.0.0";
+      };
+
+      "elm/browser" = {
+        sha256 = "1apmvyax93nvmagwj00y16zx10kfv640cxpi64xgqbgy7d2wphy4";
+        version = "1.0.0";
+      };
+
+      "elm/core" = {
+        sha256 = "10kr86h4v5h4p0586q406a5wbl8xvr1jyrf6097zp2wb8sv21ylw";
+        version = "1.0.0";
+      };
+
+      "elm/http" = {
+        sha256 = "1igmm89ialzrjib1j8xagkxalq1x2gj4l0hfxcd66mpwmvg7psl8";
+        version = "1.0.0";
+      };
+
+      "elm/parser" = {
+        sha256 = "0k4zlq30lrvawqvzwbvsl0hrmwf9s832mb41z7fdspm4549dj7wc";
+        version = "1.0.0";
+      };
+
+      "elm/url" = {
+        sha256 = "0av8x5syid40sgpl5vd7pry2rq0q4pga28b4yykn9gd9v12rs3l4";
+        version = "1.0.0";
+      };
+
+      "elm/time" = {
+        sha256 = "0vch7i86vn0x8b850w1p69vplll1bnbkp8s383z7pinyg94cm2z1";
+        version = "1.0.0";
+      };
+
+      "elm/virtual-dom" = {
+        sha256 = "0hm8g92h7z39km325dlnhk8n00nlyjkqp3r3jppr37k2k13md6aq";
+        version = "1.0.0";
+      };
+}
diff --git a/pkgs/development/compilers/elm/packages/elm.nix b/pkgs/development/compilers/elm/packages/elm.nix
index 41998f4c9b3d..67e63ea2b8e8 100644
--- a/pkgs/development/compilers/elm/packages/elm.nix
+++ b/pkgs/development/compilers/elm/packages/elm.nix
@@ -13,6 +13,7 @@ mkDerivation {
     url = "https://github.com/elm/compiler";
     sha256 = "13jks6c6i80z71mjjfg46ri570g5ini0k3xw3857v6z66zcl56x4";
     rev = "d5cbc41aac23da463236bbc250933d037da4055a";
+    fetchSubmodules = true;
   };
   isLibrary = false;
   isExecutable = true;
diff --git a/pkgs/development/compilers/elm/update.sh b/pkgs/development/compilers/elm/update.sh
index 2b5d85feeb28..920b95e5ad95 100755
--- a/pkgs/development/compilers/elm/update.sh
+++ b/pkgs/development/compilers/elm/update.sh
@@ -1 +1,8 @@
-cabal2nix https://github.com/elm/compiler --revision  32059a289d27e303fa1665e9ada0a52eb688f302 > packages/elm.nix
+#!/usr/bin/env nix-shell
+#!nix-shell -p cabal2nix elm2nix -i bash ../../..
+
+cabal2nix https://github.com/elm/compiler --revision d5cbc41aac23da463236bbc250933d037da4055a > packages/elm.nix
+elm2nix snapshot > versions.dat
+pushd "$(nix-build -A elmPackages.elm.src --no-out-link ../../../..)/ui/browser"
+  elm2nix convert > $OLDPWD/packages/elm-srcs.nix
+popd
diff --git a/pkgs/development/compilers/elm/versions.dat b/pkgs/development/compilers/elm/versions.dat
index 824ab383057f2138d4dcd431b52851a2e6b8b127..9dcfd8a2808f666b0cff1a54b79a6543e46451d9 100644
GIT binary patch
delta 11082
zcmdnk&3fwzs{jKS$c2C@1~%o10&0^r0tF|!^RY28Gcz%>OgtbtF^_lhjCS71N38`W
zPL&g2Wn^GrWMp7sU|<Fz#)${!O0b(}<frCkRzQql;7rZQ)lJSwEuOsbt?=YnMn_d{
z$CRSX#Jr%)q{MuvB0-R%l+>c6)S~=i-IT<V)XD$tr6*rz6q>w&@%`kV)A%Q^W>T8W
zAtK1c$Tayblf~o+4!+4xn1m)9G0RLYixin$%EG@nk6DcgEODJxX!1tZ8g3qtu?2}m
zC7H?78Lb$_Cxaw(*#sv`2=K8oGJ?$VWBWh3VvG1>a}I&YdF+{dDX9gic`2!RCAuZ4
z6(y4$PY6%eW#^xKja_VVm=7NZ6C)D?0}~^|WCIRy9<cGr#l^bmMVXWPx5`eo;NTY#
z1KF9GTaa3mSdv+ms#}m>R5JOXt?1+joC1@DIb0_P&xF`k#vw8}V-_FS=A|4;lV2Ng
zbAyADiGh)cfeB>8<c}Ptj69RoIpx?`7#UcYz}8NV;aojA^0pvYqbgSoBoaV+Kn`PK
zWSqQ?OJ}lZfY{^@Tx@L23`{Hx43occ=}i7p&Bw><Tv}9A8JwS1Ql40pIyu2yR+x>E
z0Th8uj0{YSjF4#Dtj5j4$i>Xa$iN5!Op^_HmQ3ExEi~DJSA6ns9x)AGWIaqw3{1=n
zOw5c-%uGxy3`{IgQ<y=X;4Pm#&6`gX9B$Ca=5Wg|O7TfdDu(j;K_OOLl31i$ln4$g
z86LNy#JudB%sl6e)I6vvc95!)#L~%*8-*vo<CoZcg?A4lBk$yi{3?v>lXLl$HecoU
zVVv&kz{ofGi~#RsOTn1QmV$hYmXi~OMJIO%DuDw#N|1N*A;GB0->pR^cL?%Mwi1d0
zr<gMWLX$TNc}_lYUT`vpupU?~hp^b>aA85Hm>35~VQFGsNoLyQz$)R%AjuwKe}66y
zM?YQ1U>9AN5U4}>3W_rGi!w_pbqh;VOH-ku%<vF{3SeqvE-Fr(ET|(oId40s5W7cy
zPHt&&HdHlRYR=??8IqH43$L8KJy(45RFUnBjQo>*#k80?85k!o6cd@;E#@%!#Cf5~
z9^%52--_Lz&Y{mJH2Jo;A}D)^vwP*|1?88+T*D3u%&hW~$&Pb{C%a1sOqP@Q!3WCB
z@SMytSz0pFffM3tW(Ecp5MpFyU|<6wMo^-GIE}-*D6t~HC=r(5!I>gAv7{)oLN{^p
zyEW32mq=QwaC(;(6{Y4G8W}@$F^FXArWEBDq~w?9=_cprl_X~7O>X26nS57rPCc7X
zW>QjVE>tBi$gSW^T#}g&OAS!Bf)Xt_^+DC5>I9c6MX4!CIf=>HB}J*JuoTAuDYih_
z43zdkG!p|e6UdVc3=EUYrFz);KuQ=GCp&hF@i8*6GBB_*LcKm&QhEzGecX_q0Zu#j
zWW**<l(_>6aKX*hvP_JkqM#D2Br`X)ATv2TwMaK7H9awTGGnj!<Ss>#$xU+A(<96n
z1t;H<6PUcq(|U5JqQGWpd3Q!JQIJ>D@{4j4OG;8xz$K8bp(VHwdauAQA&*76B(=C?
zIzK<7EXb6}NeXi&Ur=CU%gHZ6(l}XOnRWV6O-8}VD>b<%zf(|T6rL=gXvWAf`J$ZU
zWCJDE$w`W~laozErgO<Kf)of$o@^pN+2aJy<o62vlV>VQP5xmnIC+h#z~l=Gtn5Yk
zIXOv*MUyYQlLmQ#6I{X<Czhp7cI*N9kbm-DMeoVew~9^<m*=0nY=-P~dwoWZ$?p^d
zSiyzkWSdWtlQTW|z%DjWVw;?=6g2tAbm7VS<Yhrlo%}&bfAVz`X^@V|^2&4BL6ObK
z$S}EENn!E>Wno5}$zPObN`n$2BLf>FBO4<V8zVCtBMTcND;pyl8xzB1e|hoEOH?Wu
z1q47rmYkZClUQ1kpPN`RS#Y)3WInYBMybi^Y988<;tra4I06zAle1m((xH4lklw_c
z)S?pIq|}nh6M2MXuqr7oOV=$fDVluHR&4TiH4k<+kiN{6$p#+MlY`ZTCbOtN5YA1^
zb1lj%E`b`&oLZDKIZsh~vWJGy=FjSx%$)q$sg+6jiA5=s-_=V_j?m(t9HY(8$UQkn
zTaKBDfn#%*wm0Ks)q1JPZ*)K<7XM@wT@lvQyt1@RNX-_gt1!7#QIsPj*e$=fB(-R|
zoC%}YWOfaa$$`3}EX5g#hM;5wm!ABKUk;pz19e3w-!b790%d4MNF~C+2+mfUt8^2X
zxw$~~TV|eaYEJItkLD7S4;vUxHk%<b`LKcb<j)o2(^v8^@_{*$hO(2Z*dXi(LupQU
zfj4=#f&65*uVRx|8-itd`N}i%Qu51na})Ct(?OYj^G-t}#>wdcywhtn8971K79;cI
z|3)36?2t?dsd7Pa#mK<IF!`W~*yQ!bQlN5hvbYJ~=GVqOOpHR4E6j|UxfmEH&o>pH
ze8{X5<U2mz#H7r;#LC3t(v*zMqRA8IOHS4d<(V9At~NP>MPTy#U2K#6%_Sx;GB=+b
zWzNgT3(9-o;;1M;r+9LHr1a!4b3v$ZYEEiyYF<h4<aj$#4hAMjfdSIa%?;L;mYJH9
z0&3)JzH0u8X|jis;N(+QS)3e+IjI%8C5d^H|4osc{BJ)ul1ThDElIdMG-+_;<R_*i
zCgr3~p5G#xz{tSN$jA(8bbzJN6$=*R7nh_Lr52ZfDx0EAcnOD8K{GKhF)=bRF+mD(
zRt8Wp#?HXN&cMjdz%*IcT1Ew2!sezV>n7$DWF&$u0+)B7rX3>_10yp7Bg<qRYdc9U
zkYBR%i;@yy<uH3`W-=(ze$0@ZoMo+J!=9LvlbV-U05t@h-?NJI^K?^Elk-zjb(4zn
zv*A@b7btqciH?zpk&$V#<7e^7)2xNq*pd_T@(aM#>@;g(#<b~;@{Gch1C%&7PqY5Z
zJo)-h0cK_fhRKWVlP53UExuXG;Uc35G^v1^EKIQG%;ay5Rg+aR1X(gta|$LqZV;b*
z)mdnAsT2R?&Tx^*RxZ4g=R0khT>4Ge66{5oHbzFM>sb?v^2>dp9B|p3QIeaZTb@~x
z0Zt^K24WzG=;TRGLX(@F<N3i2nS#Wk;?yGDlGNhK0y<)#x_t6g=fKGtmjx!@_ve~y
z<&wz(u9s5sb0@EIk(oTzMGcfxCm(ZBW#pgCe^zWVldA|56XRx4S0|>)_dQsdlk;;X
z8y*pvEbYNFIo$ohWC<Pd$=)6TlR0e#Cv&^=Y~Je8#5nn@r{rWuPw~k+-*Qhj_v!^#
zMw2gjnX3yVB_<Uofug0PI5{IfKL_d`{><FO^i<uH%%arflKi5{phgX+cdrbn$_Ira
zBO@&8!Qlcb8ki=p^e*5Bm&TxmAqaz7<KB{!t$m~|Ff=kVGO~d6!orh*GbyRGC?&O|
z1lA5=E-uNL9LOQ6gdrnXQdy9iqMMwblarbZs`x=UYjUwq9y?o7YHnp>_GFo8$;n+D
z+>;;rluiygD6%=-mxXb1hA`jcGC$?X>C*)#FY&uS*>jbED5&@VJD-UW+D!qqOa+6a
zChznYo4h<yd~!ew>*Tr#?2{#egeNZuV4chu5FjiBD#epai%arzb)i{*asrnq6BEN^
zkk-HeF-F13wmalR85!9iHh>B!P-bCbW?%-ZSrCxV4Nep3srfni$&(MTicb!JSTX&z
z7^BE!jlgh5zR3-NqM|Ge%*bsFHU=g(s3GeEWxyq!M3Arm*f3CsLN~26FE2G`@`6aw
z$zD77CN~93O@1G^3Bxm2f?Ovrn;|t><1*j$J^YM3U>`~bi%q|%%qRlp1P8ZIULVM6
zT%MX#oS&SXTB4hrlbM<atEj+{3JN?1NUsF$M^L9iFi2|it>9fuj5d>}hUGg8Ffa%(
zG6*s-2r@DVF)#=*G6*p;3NtVWGcbxUFo=Q>qbLKDC?kUy1A`a?qZlKDI0J(O1A`<3
zgCrw^6a$0QWP@<2$ui-M%3MiBiN%>Ync47WpkQXPZb4#kae01Gif(pZe);5$0m75#
zhJOX;p1Bb>C;yzyJ9&XU*W`#u-pSJ=dnZ4eD!|0VyxAa%71U2Ki<aYL1C@E8l5cWI
zbPFd3D27v0D{{cC;QSbY$v2|?r-wT-3WGX^iLsKC{bR~t9Vr%219<ZN7z0?P1j-}u
zl7?w=Vyq+|AILyRx-BV6ovautG8ts5Nvy==9rt;;Ae|&oF+4dTR-KIroE$fI#U5p!
zJb$Ic<Z}l(H#?>tU<B9l66q%x`6oY2*J5U4V4BRGVa_N#**QatpNWBuiGiJofrE*G
zlZk<Ab8ZGJ<K!0~`1n9^1S;a0!6|TZcjg(%w9Mj+^!%I@XolxWN-Rz_Gto_|oLpEY
zA;p!Fn3s{5mr|4pEAhddg0%en$%@B>Cr9N7ZBEP5V;15}NzBVlEJ{vHf||oOJwc68
zbh?ciBll#fJpRdxbN!}&mtYi_+>jtTdHqH9$x?apASX@!_l%7L+^GZwXHcHG3TsMY
zadHOK7&b^j3FRSL3ypabVL=SaR<JC~!Z2Abe=$S`QDrbOGBGnUPj)B}+x#*=hjDV%
z2`*M}7iRK>LYc`cmI^a+PYx6k=4A!dprDXvU|?Yc$!#t#tY(Cn2C@efYz)lc_619E
z{^af4f|KitHK(7pVC0+pu9$!G!Qv}Syx_h~a#3bUYEdS*Z^O!xQeK$@>PAmqT~@8k
zk(!cHnUk0YE8f6mNLo&2fo@`6W^N+57&GvYnXF!3ES8g;4+{!jNKoiz=A}%&xJY!e
zeFfj<rRCRHCVOq*6J$=!f%Sw~lPW>gO7tD|$t!Ajn3F-J_H9WJn+etoTv1~Q&JU+*
zcvwL7?)3jsjM9_&Y9%Mnk>#6gR67yeV_8wdGx=6+=;W1O1t(k8Damp{x_O{14v8>u
zp9+-M85vkM$JH@2O}_q4WU^(0=;ZbW5k}t0a~f0_Stc7a$W6Y}AjHT&`F(>H6BEm1
z!v@*Ori~KQd({~ss<+Asf(ozAvm3pb8F?l@Yf)rm18Y-m6`IT;!pF?SzzpI~Zx>>e
zm|WS~#K<%GPpcx-Y|FMOjQo?&wP`VNFoMk%X&0J2D@A0od3)mIAJcicK#3g`Welt!
zLnfbU-#1x8K!AyfY4ZLC*~wcvyczi?b!tIPbL(_f1T~95gBqab8&Zh|X=Q=>f0J63
zC-3SMoVZzJvVMoy<WHUMT%1X%dC3{MiAC9<nrgCQm)>M^50S}=T@sUvy6mSbyD$oZ
zIBcxtsY&TMlM{PYH~;B+!wepx`PQd7dF3y@$y)s`GF+*-1tpbfIf=!vc;|$a6~$%g
zlOHY?+nnF8#ta^qST-qovh`#^DR$6kSTVfM%bQo4o0M9lTU?qpIe(hyX8y@0Ot4Nn
zxGZ5{nd~<;aq^4@B9p&Q;hTJJ>UBom$u(}$-0TcY><rB83@q#nliyDfn|yzo|77bg
zvYS1oS244Li^0s2$)Mi%x>;dzpu_+PBS;YkZksWIT1cP@eX`8#FT6Zysfi^SsYRK|
z`FX_?Wuzugogz3{dN$`|fjL^>@g$H=Q2PNI#*@9~WGV5dWu}#6=z?0Tr8$Z4CID}8
zer{4`ULvRsvi_~;<o>xbn=j1S%Q)F7M|^VIeBsGk=DC80xInoSRvJt`KTmS9{QLlM
zP){D5;Tb?_0X){l0&1-$&Xb-zV}2i~VKCWzf!gG2ntYSZ7YI&%CoDDDqnu}Q=7KIM
zaNP#-DX6IfY3wjDFo0Uylj9eNPgYzwg_{dhqUR<SB;{93p7=m|@{)yGj9in?FO+6x
zVqlp3YN4|<dwNP@ZWg>f3~owig2oRslP5ctiA>gAqzKMtk&7&3xYAQgic5<U^O9i&
z1lasy(9p!>%Zrp*l5+C%ColXeIeGUY1#m{)y@;C&+`TR-O3j1xD1{fxG4f3|TCBpx
z$il?P!aO-_vHIj+l3bGwT(~A5U(7#w?&9@~+>?Em$T6`nOy0j(W^&sS3r69|`<Lh%
zfa)*?M#xYiwBY4P&rD9uD=C7x2wcRKrKTt5WR|2(R=g|@Znb`1vRIENJwG!ir!*H7
zS1{F*pzujc%uB8W584(b=A}c&JSI<EFFyI)5?<&q>%@HF&C`~4G1~BCBxdL573CKf
zrzXKhe?b*bN`5lR=nSau0ZP=23@nhu1nMA2E`KJ)laW}Io0MOioRO1{Y=Ca+<PC2{
z<he5vi;60X6N?b}h8yI_<ow)%oYV@akGPdEm4Sx}G7^)sD|JirG7C#5FVqyC{C{~6
zqtNt1O-A9#sVl@MGn)xdZeAe^>fA}PW~3$;WkG|H8{9L1l;hw*FO8M_oA<6TVU$D}
z#^VMJ3Z>{KCnjg4PG{6-l$iW}rTpaAMgo%$oM2&MV4N(s>L|$Y$?B^`CNr(}oqU`F
zTz4@tO_pCRGr4@VHcVDR9OSF?)coAklA=o8f}+%-)ST4B;?&6(ABatUy;^wkk<}7V
z#gdcPF6W2z2zITK<jgG2*EKXSHZTScrM_P!%mYrf#U-f)y0CggVT}XG4Un;&(!9(P
zaPvE1P15AaYXl+L0+eZsDks}ZicYRe;9v#~S@*1wU<XB}ZgB=^pk?!+HRVjQ+?lyq
z`KcL+nR$rbX<}MtUY@R@ndxM~_hQ^!nRzLh$>1Tw$-B+uzyk%A>*E=PCkL8}PF}ZO
zV)_dmMqzfg%>0zpvf|17O;VF1t9T}#TdxQ%{vZ<&pnmFP`3;hrc{eaJPR^e%uE3L7
zoS2wgoLZTiUs?o>C;pVwf}+&qM9}csWPx(A$x0hR-7o&hT^ofbr*8}fmo#t#nHZQh
zAKbWw5fqM_n>W`pPe07eD8kK^m6@Jcl%8LlSTs5HfX-y$?Y^KE_GGIMJd?|}hk(aY
zAf*+kTg%AA%rH5ByV&Fp+Xdj=K=B<DgutzX%)H{%q7qPlUpG5-GGnjU<dxg`_`ng8
zn^>TmlA2VS4j#cS-_FMY4%?#C!pY|aMLEF3G@yR4zz(U&Yj!LH*ZZ+M!$7Tu$vr!H
zC!gLa01}ht%F0dGO({(*f|t2m=|%aa1-dzz(;2N9MJGSsDK8H#^+C=C8w{Td0FCT3
zFi*a}Q*^S%E`iA}wfQ%@?7GT~R?LH&4U<3a6`O3oFHe>$D?cwkF{vm&5!U$RO3u&C
zO)SYTPE7%gLruQ1kAL#seZ>l#S@}gNmAU!(u*}a=keQPPjV#cZpT_=clNC1cZRR{6
z!iY4cq;Sv#JZ+P4Pz5Q<KrI#q#>q1e+H!M&T0goa`T04;6BDIC5h#l!1hoJnQkIxg
znmYO5!BdRflY0(Hu!BlTMh2G2iw-r)aAcJhm!#+C!^Yvk5mTO;lv0#gHu=JTsmaQR
z<zZcBXxM=!LqIJ_$iU5HnZr_(6ArJQtbACQn+ufvbyF)!iV`O$OqT$O@$!Pis`B$v
zK_%$qI6JY)X{-1*b02YFWaOLdb5xNN)GuUUWMyF5oO{%RQ2?9<N)llSntSrYkHVAn
zlUO-H(=gzHp2>;Fr6zAXmdwJOky<fXP(Tz~1}7eubmq!UP0gzWRll(DdI3nY7-|b6
z11lpVD<cydXn+XRQ$lJwu(C6-u`{qwPCPETS@O6K^Yp1kjN+`|4$0)YQ+nWelIN%R
zCZ9MZ2yQ<=Kc&gb0vY0g1kL0Jr$i^~pB4u9Y(%H$3NZ5Ua56A(GB9#6FmN$2ZcaZP
z$H>S%`PdmbW+q1F$p&YoC;vaQov~u`_Oq#sj53q;&dN=;IDec`V$uaC7SQ<b<h2*Y
zCx>6CoX#fAC^C85MZU@JFStyO+$RoZ2VMNj$OCHs^RqHCvN14%#)_FhP62Cse}PpR
z)R}~)1<<etNDiEmK|PiQmsBJ{%?n0Q*NOo=B#JbAaQc!yxQ1rEtPJWh@=ZRogk!Sx
zWlhj*%jD9_+G5ZFDM;f4l%zm$$T0c+W%0?UE_Xvp<Af^}7MwYWB_)-h**K^}z@7Xw
z(3D7dYH@xptf~dM58)I>#?2S6crgmH<z(jP!4m^paq4tmb4KyaGS?ItCrkVin7m*g
z3kM^p-Nwksx;gB+3?ov$1x<j0<tCrMA+~wa4ShyMg~a6K)Z*gIq?}Y;aE%5T>nbkR
zElJHS08J?v?h>9n=eFSHgE#q*%K(U3ObiU0@7(cY1UHZ??ukzhx+gKY_Nw6IihG)q
zZ~hnDy#C%M#>rpTh-@x;@RSi=7+!xYw7K>X7bB!z0kyPC3#J!{FiK25r^Pe*`eUKV
z?T=SMhSf_mCmU`Sn|$N3;N(_SF-D=u9#4#!SQ#cid?Yn_$`eUOfywKh=o)~c4HBAM
zxv4q%dAd3IWw3Arw+7M^lXMdcG9hXhxF)ZABF)Usz%cpt6HQ2L3S4IeH}S-uP6ai|
zH}8GAnvs!fa^`bsW@bjF$t};5C-3^lJ()j<bMlYpA>iqet``E(K_gI6mzSbj03LJ$
z7kAn(_$Q~oaD$9ef@2YpE+#j=kYp5??r6p+4j#|i_hK?=dPrz<>`M)%$>{-n0t_sS
z44`f;sET7?U}l^g_*!c6uGimWIdV%f5>s+gE1@2NHerf0bc^y!C;yL=#83erq9`wd
zHu*Qaxda+f+&t~ABO|D<HaX(G#AN38xk7@V21aS7E~w>{p9dcKe)vIj^1o-?pwY>I
z_wkTucKaYU`Pv6lQI@>S3|M=NzaSOV{z}Z5e4$iwGWSRO$(JUJgR6D(kDy_LxR26o
z(6ZX#qtxWdAALb(iQx1uO-Am?-#(r<6aW<)42+<D87Sw0nt-6Z3F)MRNYEG?Ge{cL
zTn7ySJp80R{jUWh9}9b4e#t}$xygGSxhF?_7TB!*Ihu7c>rDYhmdO)-M4=T(Uw&wT
zx}mJ#G4jcJKb2uQ9#jf|3UQFl;3;s1$*+FOOm6rYKD}IoQ4pLkKmJr_<eDt`OL}sT
zGS}pfKSd`8{E~r1F~qr`7Ayk;^W>^ub0+^fEVx<mcLn2Q2_4?a(yO>+I0{mWsuJ_E
zVW9?2nV`}C%)Io;AHT>=Zu=`d`M@6$b}>+BFfvSDkR&?!!ynKv76Yg>V_=$G|5s|V
z#@}{E@5vkf-eVM)T>DpM@``^#kbw<&xdqCcphn2CfBujL9dtQ{$Y%EcT8xvUlKG~V
zG4f6IVzlDo$|xx*&@D+U&Yu2|g;8{>9V5@w7Dj=|8P5f{Ss38+pi}c0#kL+|WMrN^
z?IIr+BWUiFnVEr^dHMuqM%n3am>Gp&zMMXTnNf7QA`7GFWDg~w?M^I=mW<QOG#L3O
zS5D)ep2x}<3MxjopJQd*%{X~`E-xeV^eOC&dpS9ZGV{{Q@^ezAM+q{jPyU%9$j(-j
zSz&5mIC=gI74VGW^gs^A51@ewDfXfq-Rw;G#2vU-m6=zTnOZ*i;6btJ!JLfhpll79
zUz$FFi&1R)Tu#Q*)2BN!@=lIh!8N^}i&2n~b$TBcqb4Ko^c`G`DiEH;^iN!jBB0`I
zdLJhv|8zBOM*hiFC&Z^u=VIia9>L8h2Fg2N9xF>pQD!PA-nMV#W<0~h$UD7`k5Q2o
zROv8I7vN)*oxYoo@v<^+QGRY>QD%NlenDzgGBo3Yn-v+kiOIU)nYx45C8ziEGs=S;
zEzHcw$Ta;RKVujupr)VTXB33A0g{VhZ6=lJ&H{|d?EDN2{EQ3&(?9StN=@G<z<3y3
zD}r@QpDV~H%Lbm~W1Q^BCIS|mCdkM-dCp}1$uriAOwTuDWS!0_#K_MIuB)aW;AfQF
zZXm?Cka6;icHS6}Ab1)a>R`^I%EUa~;?z9YM34liv;Y+qnK`LNx~WA)`9-?L#mVrV
zE~v8&$rF%_kCd3EKNe;*0L9~U6%j@y$OsPebWah+ce0#CmH8!!24+SkP<wenGwZsb
z1p`I-lLe1TD;HH3RT@Ag!5Jv8G#4~50Tlwx<xDpaWpv^KCkjy0zZlf9o1QMps4JM8
zQCtG^0Jv*5x$d{*_KBj5kC-R__#(c&U6Qe$ak7~_A2+z3WMl-jBc|s_GfGa^k!Iv)
z6q;@$&1k?1ZY*ujmS(hJ1lQ}+x5_Z8gG&-fDGwf21Qp^eObjecjN4zzFn(s5eo2K<
zbn>qR?&;^`8RHqHr|T&&y7DjyFfa*%n;DD@)9V!(MW=TtFn$1yB~5QrWRw6+n}Zm9
zkY=N9N@j6MVqP-XM=KQ>MIqTcH8($NdLaj+@bs06jJmKA2~><Rf}1}KjLg#)C^E`T
zXH{a{&!{;4s1l=xG^jZRY9fJV)Y(C;KhX3bWYlOnuQFpQsQ#Y*RGCp=`UGW0M_8j9
zv~&Wzgkt(VWkyXwPzr;`GAN3t-%)0ioUW(BC^)(6xClglEQl9UDZs`EnwVss-l)Qu
zHo0=D$n+m7j0ubqlQ*6aot~%4sLKYK)t~O5#wb0RgHK}nIaS64=E=`9geLEN%QOA0
z1|#2eJx#{PlOK5rPyX?be>$@kqxSSS8lW^>nV6e1*->41y1o{pGPpwq>C}M|A85pI
zdZHGiDI~HowHSG)Z`5MEJ6%tUk(YzLATb9tLp52jT4s8`Hsd))j>-F%NK8-EWfY&@
zqQfZ2$US|U4x=113nL>$@U#x20I2>FnEqOakrPx7g2f?mk({5CKl$S{vFUSl83iB%
z$e^}<Zem^~s9QHZLzhutI=3#P)Z|_NL?Aq85HHh%53FT+g)XBwIR3#Z*XlA#f|{0$
zpg|FEdjOm=L4!JAOD9{l$v{l`pvx!*o~whVLD0a~^aNc-2@Z~u)I?p-1jRy4VX#_W
zo|24I-Qv`e65X7{w8@FjML<KS1qCA8Mf4ao7$-|H@=bTwXH1!XOp8%qazYB{Wc9NG
z(=X~Xra(d#Qqh3Bjm!+&T?`oYnN)a7@{5X6D-%nSGfPU~?GunaNub&4l+@(R-06%m
zj3U#EjTn^}xh6lf6y|1N1vRt5)z$QkMvNh#Zp3t9W5#es-s#!Kj4I5mOpMb7O&CR{
zFE(b329=I{lc6m&kT7`KZ@PpDBky#76GnGNP~S)t)LMabaab6puQOqs1};XwnlcKq
zu!ADup@7(Qe^bVEa2SJxWmwX4;LEnat#0tDJW$GEV4VKWlramI_~9W75|x-<WyZ)0
zHf5?A<2e=1varnTlKi3oA81ho?(S!07A1m;uRO@4YXX-jBh&V1bH)vf5*%fj#rdES
zVW@g=M=vEm7d(W&o!gR82h?KboorvsJ6*zxk!O0i6{8p<&-6SiMrlMRaeAi}qvmwb
zFvax4R*c%RoaL!WNg1WZsjwM6aQ6b-IZjEPEPqdC`a3Je`pFS2g3|@;8CkbCSTkN?
z65%M%&q+&6NriP1SxYi=KojWGgX|cqkh&1?ygog^o>64_TRX-#di;>q3P=hzTnnl_
z7(kQ3EDX$`(MLu`7DmuAK^8`q>CfyL?b+EX4KgYXGN#M$FzQTKbztn_02kLuMfsBr
zrNpK$abQ%O+_6Jw`V|L8Wzd-JbXG^kpvlW4`FO$Ox6p`SoSx&zsLd!aeTE~W7I?yL
z`bS4b@yQb2qSN0vGX4@}txC_&fc2cg;hS7s25ur~x-#-j|LVl}YciXI$aD=?M*ivi
uE{r1V(D<J&@60Ga-Pwil3aB>#lGg)8fGeXSGb;n*bVXN2ndwtp8D#;VZGr3n

delta 5238
zcmcchgmq&#s{jKSNd5v-46KC{1=J>orVC7T<DV!XGVuW`TXAwmYHs3m$6!VgHWmg3
z7Dk4N(^V%&%omv`&O7lz=j17jj+;f97#SzmJm#LP!mKR7%E-XL$jHFNz`(@F0FsDe
zwwTQC#65Wdv)=SfO-8}VKUnxDf6L(C#3If#`DGsW<XASL$>wY|lb^E*f^~zmGB84Q
zbF=@Sd@53C@@@|P$%Y)6lTUMqf)z0`GB7eSGBSY_PM*juKDmz5b#eul+~ilBB9ni1
za!*d+7MLu<r6kM-au3)=P**W9g4JhpnNH5I<(<5iOK9?D4)Mu%xK@Mpui&nk{G&o-
zvNezD<Qp#pCKvGVOb-ZQWS`v0qdNH~Klfxt-oNZj5bGy%@GY7Aqm*xQ2EXv+3w+Xy
zT$A7M$xTk=mzsQmk9D#Ue*_N;$a<(-CmRYWZk83;!^p@pnb$>vhmC=Oje(Jkfr*WQ
zc{8I>4kOs%D}|*ePZRc=EGi-j<?~K<6^WYuBY{zH@=9T$$wx&(!Qr-2n0K<NsNeL?
zFh;(~mSSR)SBXkY?pnePW<L`Zocw$@NIZ42nfS`dI~NOW{w}_ak&$omI!Ud`w<SZs
z(xp-&lS8ELPp;tNo9rU3G(C-rQE>7dX~D@`q<>8QQOZC0h)g^q$K;P|M48zb7$=v@
zI!t~qJ7+SFe3uwI$Y-EP0AYBXO+F~U1)LU|6=qCcxt)9RK1H#~_KJ6=OX@T7ZPrm@
zVw~)+$~rkuxf*PLrIx_vP!)H^$&zYwCX1*GG73#rQ#YIZSy_B?nYz<txi=z{wM6(P
z|J4zgJXu3<x+NDQ&*bwu{F4``uueX%;WpXAO>lC#n!w~mni11If*E;PKxuTcpqB6C
zPOZ7{z-MA$WS(58B{A7oTbR*!a-#Ok$wgY?n{{+587JS;^<<QouE57AG1*4XVDc5c
zfaz||j8c;itmK?5uFpHUS%2%~3kLj~D-1H3#n^L8i*iegj3L>DfeR7@lPA8C-|S`L
z!Z`Wa1@Xx%Ors`Ss_{%-X(qywk(yXAInhO8vy*uQ^W-a5Qj>RX;G5iRB|bUST6Xg8
z9&Rvuy0!G=PDbv@hpnwQo7osKPOiw~ot(?VIl0}oO$eHPK>^Ijz|6qF%s5%e&S3I#
zXOYQTc6^)5?RuCP1t+sO8c()zTrhdg7w*YYPU_R6ycoGA@1M#wS;|Rpa=w%K<{;;1
zOw(7|GICG$bjzCj(%o!wpoh-n-yXu7?L1#GPZyA66rb$m8#8&atjOlAz84v%YZNky
zO#T_jJ9&eD%4FXFk;xp_`6u7-=b79Tuxav)zkFPb44~Y{%)rPp`D38y<VArglO2Ox
zCjW>LnS3&kck-H`n8{Yb5|b^r@k~w(R$=6u?EhA5@|<9i&6|TAnI_AGJpe0R5y~@J
zKHLSI7*>SxY;Fi|Vw`Ln**n=%fp7BCNP)?(Bh@GSMD;@QF*GAFFoLXQnEW-WVDgJV
z!O1nzI*{auEYHly$igr=F-Cl{RZQIE!!f1c9JJXdmW2_Nj<_es#VLa`*rd4olUGFZ
zO@7D0#sTsZ6B8rDWcw8P$y?(ECv#lkn{IE%$UFIYg7{>{gn-E#;#nupN)QB>9ea}a
zCtLsEn*1!GY4Y5}0ugYQ0GEBt3=E)@2nrm=RK>~RN#fw7>K89O`Dqd;{1hfXOAwxX
zHrW+yU|fpebPX9sp~=q^geK>wvQD0z(zH20br%z(>SV2q{K@w+W=>w4`4!}Dp2-`t
zZcIMmBr<tH_AGD;ha?Rqrp-P%tc>!|Gzk&}1rx{_tPBjS42-Oxa)x1YWp2x4%{>3<
z5r&L>leL35CwJxxPF|K*hFaK3<Oxm=%NK*B0+5O``4W>WBzQTPm>HOu8JQU-H|9$U
zu%_iFmli`a10xgTW{rZQ?3-mOHZe{PyDu^MW#w^3zR4S_v?kxHGH2wQELN>G{Vxk6
z`{c0df74kw8HJ~Ng)s6?F0VN{c}^Yw<oETgn>W^KGEe4djAi7WoYkl}*}hS1vV^$+
zNU;bjq&m6KXg=AvsS{jA-)x#a`PM3_$>GhylmAw7ZC=+L%Q#&si;-{g^H!0`$1e+R
zp5B_p2+2a=XaN-j;4CE8o)0c6r?qQ>%hGA>{G0EzUtyYDc3f=oudeFJo4ZRU>-TYQ
zPUyMDGQHZCk!SL~Nn9)}$@xW-4b_Av-<`xg`N~AS$(DTFV7Bxm9&mOBiMvhWgX@@_
zJE?8*&Mgo{Jd?vFYZ`J-E}pD3*;0*rvi}tE&6g%WW}JL_y4vJ>Q$-kgCV!r)GFf4+
z%w)4^LX3QqJ*R1bd6T9|OpYoLoP1}x=;q7QikKO>C%es31WUEe65>a#a+xL{oGLrL
z!k1BE^8Hy&a@?RY3gUT21|}v3Pz16tFo9D86Z_=E`3jR4&7Q)@H@QDmVzU1np~=Rx
zWjS*)i%WEi3vx0iZ(J-1vUc+BIX<Y#o0)-;nUR5Ivf*sG$u@KMfgJ%!bfB6W?1;&l
z^SnU@pAwtgJx^qE>U^2W`{ub$wp=g3%*4P1cE0<3!O3BB)h0L2_n5RmY;vUx_vF|G
z5|f=4*n^`5#9p<4ce3SV?#WS$1U6q?@P-*&S4~|aKKbPmA#j*;E_K;lw^W@OoWCdU
zToFB4W(nWskd-D(ldoioO!i*GH+k)9ugUDMg(mx~;hikG<~k$K<d17qCQGbMnSA($
z;PltwjGUWiuB~F8?6lEo`Zi-mzR5>72~A$L@y+Dxo3y5Tgfj9mF)&UR*_<_b!WNm$
z7dP)^oNPW%WHR@5p~>5~x`A!EwN+@c+O~k{9XyN@lc#T+4|0sq<ofLblcTqbvVfWk
zlOJvu1y|~pSA{0O+#bfrG1*~<1X#3S$CSy|J0&Nth!&h4FUZKs#t3Q`FitMs={))A
zPDOB{5#MDoxo(%tWKMm)$v1a#Pu{jm6dXi#y96e`VdDW8FROQPPZrrN%*ZoYW4FrW
zOS^<7r|cG;Y<X31^0D3gljrPS&&V~|XOG-ur9EPkS#}Cd@6Kc7p1fd>!esG%vXk%b
z5u9wXch%&Yed3dC_wa$jd~?mdD8|W=2LvZ;9XL06&cUGRZU&6vlUWamOg?;2WU}QU
zfyovR_$PB7=G#2?kO|{tmLsyDa)o#LeFa9Y$#zHffg`lzsK{i+qrQ{HE{IO<JZd+&
z!iR4%NKE&b#AJ)3>XY-2@lUomsx+DJxX$FP<4KcSPDpJIKM~6`S?+ZFWbu6hlNGLU
zO`d*QWb)(FnxJ}Ov+@~1#_8g|jG~j9&Z<t|;K#@_`OR73$tTYSgQO>KJu9-={oG7O
za5DIKzMdJ<?A(3X7vwldp?Bg6-(-U;Zs4XQDAj_?7A8if$p^29PM&u~0HjiU@`)=G
zCjY#;8kC#4CvUnI2Cgo|uFFpUDbL6=dHZ$V$#vI-roYT&6q&s3x*Vu<=HC41`ZZ=y
zk`bTGb(??k!`pe2SKJYp+;^vVvgX}$;G#hP9^Yo+du)u;`$0Kg`@Z&Mi&&A#x%X8-
z&FaZ3?wd_^d$5&}WAdK|5|aZS%1pL=m^_)|u`mluN@5AP@bP>kJX!tG>dn579T*w8
zC-*&3+`Qw72jgU~XDOQ<pZhQ~a!mg(%P7joG&%m2<m3ad#3%o9;h+5SmE80nmW=$9
zC0}by7PAnX{Nfeg<mA_&)UvTkbaKyY{>@8X$DvgqOrRoznTde~l&KjRK_T?;z072X
zx7!%YH-CSd$~gJqd+Etl?@us_O?Lj^G@0>}=;Q?-Dktw)DL6UuBj04}k1mscrU*{{
z`GIfpl8=8Uznsl246eHwSs55v86oMMk!|wF4`P#Ve-fA+WFRt`>9Z_2kK2FN02h;`
zpOrz?Fe?KK69dEKb)PjMt<=|_wIPiHP@N5G89^%C$qT-SPj>#&4Q>kE|5CAe+E-`B
zP2ZImr*AW66r7y;Q*iR{AH0*NS4mFJ{qc6P^*6!E$A9u~ZvLsyxcU1pKIX~llSC#*
z{NvlK`_GaQoU5w->x0wPuK$|g%4PGH|C<;=?T+oc7#W{3f|@bY%~=?Qwx4EZ<YJsI
z#>%*A`a4!eF-F1ZtZa<N(+yY{C8vk5F-kJ>PtRjx)Sdp4jZt%QPYB0kfh%mF#s$xG
zeRjsa$tSl8PXEcy$h-X>JL5dY=@qJs0@LLs7};4F8JHOvr_bhOOa_-K(}lShgF!iK
z`Wi0AFi^WeaC#6o<K)TSn%vvJaWiT%O}_DhcXItQHV#nI2DJjV+ww6AFizjX&v*&!
z+zbIm-tDUd7)=;K4aw;{1Q{i!^9nKMZa*i)Xb<-F^d-WKV$;n<7)__o5@EETE-1<<
zJbkeyqc|%lNia^|FTyA_JwcSwce;f&qX-id!}OD)jOQ6Sr_U5)l%9T4j8S{?2{oSW
z2I7oatkbu<F!C}pGcZiglVOyceoThZ9+Uv5KbK+T1@Xit-+ajps@|Cxru)k>f@7P7
zfrXKAdV(CI?DXZbjNy|td<CXUaWZmE&yZsjoo*n<C?vxPs@Y&YJ8)kR+~tJ0FHw%s
zVzP&*`1EaZjFUkflI>CQj1`c`I;F@cG2L2`k)Kg`y0;>u<#YjMMyct`6&c$Zy{79c
zG2R0S=uG}mAv!%unbB?gX=O$k#_7Lf7<s0jR$=6w{QZ~2bZJ#arRf=}i~<rI5NCjb
z8r(o<0kyUmSQ)oZR%H}to}O;WC^DTxlTmc~eGNt-P{IcBw7{X`qRD8<IDLs0qX#IV
zZ~vvmxEm57XLK01O#h<G_+fI?Gr{RU^ceZ4o9Q!3g5&O=0VDtPYJJAjjJ%T*d4#7&
z88C`WFEn6OXXKea(|}P0#1@-=&45t^RPs-+04e7+WaJ0+2}GuYbvqd{iXqIZGi2nM
zoGBo(eW4-a874;V>3JrMiqjcQ7-c433YVDN<HR-nvI*nH>HAF?6()0B5twX~!Zkh8
zj8SkpuNkA=<d=Co)6ZKl3QW&3W8`O4oL*(dm^^)vC8Naje`bt_CwDSJrJtEI%7UYP
zr6r@_bO&=r*2#ZQ^MgDQCOkdNf>8vlX?uqS<3dJoUyc=&p&6&!SusjZUv0$*Zb47K
zX2qy9{htjZ&-Ck7jC|7-tr@RRkFsI3p1#+HQE5AmE#rM=P~&(zlOtn2BPcIV=Wt>a
z5@1iw$<@s&FM+mI1*RW%Vl<e}=)@?wUC5bHi4oM@nC|Mrs6P4oYLV?dE{t!OrZ016
z3}h6a{==Qob^1hiM$zeU9*iHr5jex0k#BmgCnFcA+cy1)C!;Q;B!YB57@0t6fq`-Q
zT~9`t$!T)pppaj|C^4Pco6%!>nm1!AxEPtf)rV1F`WtUXM_$+<0TXE0WcoTEM)Bz(
zK8!*vpoZP_g))r7Ahm*=MXAN9C5cHnsgn!2#HMfaVN{shSH!^$>4-5gGBPnuf8)cL
zHu+|-;Pf<K#)Qcc4!qMZ`!bqMZ}el7-mc}xSiwB~Tp;7)=?{Y#Wv6$AF!D|}3}zIc
zZl1`<$Hd408s`w1o*&Gp01l3Dko?+U#=FyZg)p9<eA1I|@`e{&(`SS+@=xCx$|%Ul
zHT`rbqulffVT|G;9EqhR8M>)CxzG>><%-FL4x-Z+g))jyUmnIN1@Sa*IHSPyr(ujz
zpyu~<`3OdV>9XOB;*+_L@l6NIg@!Xqf?Dj1pf(e@z0L^g$xUA$&Zr0KJ#SBoVANm)
zm37nSL^7sKZrLa}`F|M)E2u(Yo30qem;)+q_!t>MY{~6Aq8P=PrnAK|Dlu|`YsKmJ
z#Tj|0`^7T)f<|tpuZd+0XXKgA633`AeM20h$aMQS#%NG=11Xrd$1%!)dcM<l#4++r
z{}{*U4$kk82nLlj49uXK5yYAv8P7NkoEx|j83m?WCNPFgezBN;`oDNa0aljuoYK_E
zf%B!Ob0#thPJf!f7zEA>U|xJ8BQK~SHN7s8@$B~AB*qnt+cQ!abr>h_JR~xGT`Jh^
z7gHIfr+-algw%f1jnWvkr%y{`tcRpLa52cl0ICL=85y=~r!!t+ny!(>ST%WynaK1#
zS&Tm?H>ZhAf0fN>F+DVgv1d9@E~5xIEqCWI@=dqTWfTKDHY=AgaB@YSFsMMkmdmKk
z$TyuSk5Oy8Q68fT<Mf<DM*ivj`Ha6nwcm7|0!IGnYYG@eAXShJNb*?$;}uXPB{*H9
Zh*5O<<3dJBM(*i<3mFxsD;6<Y0sy@1jt~F<

