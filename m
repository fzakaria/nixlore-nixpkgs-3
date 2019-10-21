From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Elm: 0.19.0 -> 0.19.1
Date: Mon, 21 Oct 2019 14:33:23 +0000
Message-ID: <71538.patch.5235b190459f@nixpkgs.nixlore.dev>
In-Reply-To: <71538@nixpkgs.nixlore.dev>
References: <71538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71538/commits/5235b190459f0fb55ebf0a05887fc89b7f1fb5de
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |  21 +++++-----
 .../compilers/elm/fetchElmDeps.nix            |   6 +--
 pkgs/development/compilers/elm/makeDotElm.nix |  10 ++---
 .../compilers/elm/packages/elm-srcs.nix       |  38 +++++++++++-------
 .../compilers/elm/packages/elm.nix            |  24 +++++------
 .../compilers/elm/packages/elmi-to-json.nix   |  22 +++++-----
 pkgs/development/compilers/elm/registry.dat   | Bin 0 -> 86479 bytes
 pkgs/development/compilers/elm/update.sh      |   7 ++--
 pkgs/development/compilers/elm/versions.dat   | Bin 94810 -> 0 bytes
 .../configuration-ghc-8.8.x.nix               |  10 +++++
 10 files changed, 80 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/development/compilers/elm/registry.dat
 delete mode 100644 pkgs/development/compilers/elm/versions.dat

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 6949f6e3b2ad..9dbde319f0a0 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -4,7 +4,7 @@
 let
   fetchElmDeps = import ./fetchElmDeps.nix { inherit stdenv lib fetchurl; };
 
-  hsPkgs = haskell.packages.ghc865.override {
+  hsPkgs = haskell.packages.ghc881.override {
     overrides = self: super: with haskell.lib;
       let elmPkgs = rec {
             elm = overrideCabal (self.callPackage ./packages/elm.nix { }) (drv: {
@@ -12,14 +12,9 @@ let
               enableParallelBuilding = false;
               preConfigure = self.fetchElmDeps {
                 elmPackages = (import ./packages/elm-srcs.nix);
-                versionsDat = ./versions.dat;
+                elmVersion = drv.version;
+                registryDat = ./registry.dat;
               };
-              patches = [
-                (fetchpatch {
-                  url = "https://github.com/elm/compiler/pull/1886/commits/39d86a735e28da514be185d4c3256142c37c2a8a.patch";
-                  sha256 = "0nni5qx1523rjz1ja42z6z9pijxvi3fgbw1dhq5qi11mh1nb9ay7";
-                })
-              ];
               buildTools = drv.buildTools or [] ++ [ makeWrapper ];
               jailbreak = true;
               postInstall = ''
@@ -32,8 +27,14 @@ let
             The elm-format expression is updated via a script in the https://github.com/avh4/elm-format repo:
             `package/nix/build.sh`
             */
-            elm-format = justStaticExecutables (doJailbreak (self.callPackage ./packages/elm-format.nix {}));
-            elmi-to-json = justStaticExecutables (self.callPackage ./packages/elmi-to-json.nix {});
+            #elm-format = justStaticExecutables (doJailbreak (self.callPackage ./packages/elm-format.nix {}));
+            elmi-to-json = justStaticExecutables (overrideCabal (self.callPackage ./packages/elmi-to-json.nix {}) (drv: {
+              prePatch = '' 
+                substituteInPlace package.yaml --replace "- -Werror" ""
+                hpack
+              '';
+              jailbreak = true;
+            }));
 
             inherit fetchElmDeps;
             elmVersion = elmPkgs.elm.version;
diff --git a/pkgs/development/compilers/elm/fetchElmDeps.nix b/pkgs/development/compilers/elm/fetchElmDeps.nix
index 3da2445e0c52..05dffaa9e2eb 100644
--- a/pkgs/development/compilers/elm/fetchElmDeps.nix
+++ b/pkgs/development/compilers/elm/fetchElmDeps.nix
@@ -1,11 +1,11 @@
 {stdenv, lib, fetchurl}:
 
-{elmPackages, versionsDat}:
+{elmPackages, registryDat, elmVersion}:
 
 let
-  makeDotElm = import ./makeDotElm.nix {inherit stdenv lib fetchurl versionsDat;};
+  makeDotElm = import ./makeDotElm.nix {inherit stdenv lib fetchurl registryDat;};
 
 in
 ''
   export ELM_HOME=`pwd`/.elm
-'' + (makeDotElm "0.19.0" elmPackages)
+'' + (makeDotElm elmVersion elmPackages)
diff --git a/pkgs/development/compilers/elm/makeDotElm.nix b/pkgs/development/compilers/elm/makeDotElm.nix
index 1bc8e61d27ca..3ceaae450f01 100644
--- a/pkgs/development/compilers/elm/makeDotElm.nix
+++ b/pkgs/development/compilers/elm/makeDotElm.nix
@@ -1,4 +1,4 @@
-{stdenv, lib, fetchurl, versionsDat}:
+{stdenv, lib, fetchurl, registryDat}:
 
 ver: deps:
   let cmds = lib.mapAttrsToList (name: info: let
@@ -20,11 +20,11 @@ ver: deps:
 
                };
              in ''
-               mkdir -p .elm/${ver}/package/${name}
-               cp -R ${pkg} .elm/${ver}/package/${name}/${info.version}
+               mkdir -p .elm/${ver}/packages/${name}
+               cp -R ${pkg} .elm/${ver}/packages/${name}/${info.version}
              '') deps;
   in (lib.concatStrings cmds) + ''
-    mkdir -p .elm/${ver}/package;
-    cp ${versionsDat} .elm/${ver}/package/versions.dat;
+    mkdir -p .elm/${ver}/packages;
+    cp ${registryDat} .elm/${ver}/packages/registry.dat;
     chmod -R +w .elm
   ''
diff --git a/pkgs/development/compilers/elm/packages/elm-srcs.nix b/pkgs/development/compilers/elm/packages/elm-srcs.nix
index e1f941626dd7..0d4523b8b098 100644
--- a/pkgs/development/compilers/elm/packages/elm-srcs.nix
+++ b/pkgs/development/compilers/elm/packages/elm-srcs.nix
@@ -6,8 +6,8 @@
       };
 
       "elm/json" = {
-        sha256 = "1g0hafkqf2q633r7ir9wxpb1lnlzskhpsyi0h5bkzj0gl072zfnb";
-        version = "1.0.0";
+        sha256 = "1a107nmm905dih4w4mjjkkpdcjbgaf5qjvr7fl30kkpkckfjjnrw";
+        version = "1.1.2";
       };
 
       "elm/html" = {
@@ -16,8 +16,8 @@
       };
 
       "elm/svg" = {
-        sha256 = "08x0v8p9wm699jjmsnbq69pxv3jh60j4f6fg7y6hyr7xxj85y390";
-        version = "1.0.0";
+        sha256 = "1cwcj73p61q45wqwgqvrvz3aypjyy3fw732xyxdyj6s256hwkn0k";
+        version = "1.0.1";
       };
 
       "elm/project-metadata-utils" = {
@@ -26,23 +26,33 @@
       };
 
       "elm/browser" = {
-        sha256 = "1apmvyax93nvmagwj00y16zx10kfv640cxpi64xgqbgy7d2wphy4";
-        version = "1.0.0";
+        sha256 = "1zlmx672glg7fdgkvh5jm47y85pv7pdfr5mkhg6x7ar6k000vyka";
+        version = "1.0.1";
       };
 
       "elm/core" = {
-        sha256 = "10kr86h4v5h4p0586q406a5wbl8xvr1jyrf6097zp2wb8sv21ylw";
-        version = "1.0.0";
+        sha256 = "1l0qdbczw91kzz8sx5d5zwz9x662bspy7p21dsr3f2rigxiix2as";
+        version = "1.0.2";
       };
 
       "elm/http" = {
-        sha256 = "1igmm89ialzrjib1j8xagkxalq1x2gj4l0hfxcd66mpwmvg7psl8";
-        version = "1.0.0";
+        sha256 = "008bs76mnp48b4dw8qwjj4fyvzbxvlrl4xpa2qh1gg2kfwyw56v1";
+        version = "2.0.0";
+      };
+
+      "elm/bytes" = {
+        sha256 = "040d7irrawcbnq9jxhzx8p9qacdlw5bncy6lgndd6inm53rvvwbp";
+        version = "1.0.7";
+      };
+
+      "elm/file" = {
+        sha256 = "15vw1ilbg0msimq2k9magwigp8lwqrgvz3vk6qia6b3ldahvw8jr";
+        version = "1.0.1";
       };
 
       "elm/parser" = {
-        sha256 = "0k4zlq30lrvawqvzwbvsl0hrmwf9s832mb41z7fdspm4549dj7wc";
-        version = "1.0.0";
+        sha256 = "0a3cxrvbm7mwg9ykynhp7vjid58zsw03r63qxipxp3z09qks7512";
+        version = "1.1.0";
       };
 
       "elm/url" = {
@@ -56,7 +66,7 @@
       };
 
       "elm/virtual-dom" = {
-        sha256 = "0hm8g92h7z39km325dlnhk8n00nlyjkqp3r3jppr37k2k13md6aq";
-        version = "1.0.0";
+        sha256 = "0q1v5gi4g336bzz1lgwpn5b1639lrn63d8y6k6pimcyismp2i1yg";
+        version = "1.0.2";
       };
 }
diff --git a/pkgs/development/compilers/elm/packages/elm.nix b/pkgs/development/compilers/elm/packages/elm.nix
index 4edd9bebbc6b..644a53fd6190 100644
--- a/pkgs/development/compilers/elm/packages/elm.nix
+++ b/pkgs/development/compilers/elm/packages/elm.nix
@@ -1,29 +1,29 @@
 { mkDerivation, ansi-terminal, ansi-wl-pprint, base, binary
 , bytestring, containers, directory, edit-distance, fetchgit
-, file-embed, filepath, ghc-prim, haskeline, HTTP, http-client
-, http-client-tls, http-types, language-glsl, logict, mtl, network
-, parsec, process, raw-strings-qq, scientific, SHA, snap-core
-, snap-server, stdenv, template-haskell, text, time
+, file-embed, filelock, filepath, ghc-prim, haskeline, HTTP
+, http-client, http-client-tls, http-types, language-glsl, mtl
+, network, parsec, process, raw-strings-qq, scientific, SHA
+, snap-core, snap-server, stdenv, template-haskell, time
 , unordered-containers, utf8-string, vector, zip-archive
 }:
 mkDerivation {
   pname = "elm";
-  version = "0.19.0";
+  version = "0.19.1";
   src = fetchgit {
     url = "https://github.com/elm/compiler";
-    sha256 = "13jks6c6i80z71mjjfg46ri570g5ini0k3xw3857v6z66zcl56x4";
-    rev = "d5cbc41aac23da463236bbc250933d037da4055a";
+    sha256 = "1rdg3xp3js9xadclk3cdypkscm5wahgsfmm4ldcw3xswzhw6ri8w";
+    rev = "c9aefb6230f5e0bda03205ab0499f6e4af924495";
     fetchSubmodules = true;
   };
   isLibrary = false;
   isExecutable = true;
   executableHaskellDepends = [
     ansi-terminal ansi-wl-pprint base binary bytestring containers
-    directory edit-distance file-embed filepath ghc-prim haskeline HTTP
-    http-client http-client-tls http-types language-glsl logict mtl
-    network parsec process raw-strings-qq scientific SHA snap-core
-    snap-server template-haskell text time unordered-containers
-    utf8-string vector zip-archive
+    directory edit-distance file-embed filelock filepath ghc-prim
+    haskeline HTTP http-client http-client-tls http-types language-glsl
+    mtl network parsec process raw-strings-qq scientific SHA snap-core
+    snap-server template-haskell time unordered-containers utf8-string
+    vector zip-archive
   ];
   homepage = "https://elm-lang.org";
   description = "The `elm` command line interface";
diff --git a/pkgs/development/compilers/elm/packages/elmi-to-json.nix b/pkgs/development/compilers/elm/packages/elmi-to-json.nix
index f6a0b9e24263..87b02f013f85 100644
--- a/pkgs/development/compilers/elm/packages/elmi-to-json.nix
+++ b/pkgs/development/compilers/elm/packages/elmi-to-json.nix
@@ -1,27 +1,27 @@
-{ mkDerivation, aeson, async, base, binary, bytestring, containers
-, directory, filepath, hpack, optparse-applicative, safe-exceptions
-, stdenv, text, fetchgit
+{ mkDerivation, aeson, base, binary, bytestring, containers
+, directory, fetchgit, filepath, ghc-prim, hpack
+, optparse-applicative, stdenv, text, unliftio
+, unordered-containers
 }:
 mkDerivation {
   pname = "elmi-to-json";
-  version = "0.19.4";
+  version = "1.2.0";
   src = fetchgit {
     url = "https://github.com/stoeffel/elmi-to-json.git";
-    rev = "357ad96f05e4c68023b036f27f6f65c4377c7427";
-    sha256 = "0vj9fdqgg2zd1nxpll6v02fk6bcyhx00xhp3s8sd7ycvirwsim9n";
+    sha256 = "1kxai87h2g0749yq0fkxwk3xaavydraaivhnavbwr62q2hw4wrj7";
+    rev = "af08ceafe742a252f1f1f3c229b0ce3b3e00084d";
+    fetchSubmodules = true;
   };
   isLibrary = true;
   isExecutable = true;
   libraryHaskellDepends = [
-    aeson async base binary bytestring containers directory filepath
-    optparse-applicative safe-exceptions text
+    aeson base binary bytestring containers directory filepath ghc-prim
+    optparse-applicative text unliftio unordered-containers
   ];
   libraryToolDepends = [ hpack ];
   executableHaskellDepends = [ base ];
   testHaskellDepends = [ base ];
-  preConfigure = "hpack";
+  prePatch = "hpack";
   homepage = "https://github.com/stoeffel/elmi-to-json#readme";
-  description = "Translates elmi binary files to JSON representation";
   license = stdenv.lib.licenses.bsd3;
-  maintainers = with stdenv.lib.maintainers; [ turbomack ];
 }
diff --git a/pkgs/development/compilers/elm/registry.dat b/pkgs/development/compilers/elm/registry.dat
new file mode 100644
index 0000000000000000000000000000000000000000..14fcb12a74600af0db57c591206c9d18b3bf2207
GIT binary patch
literal 86479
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%0D)gFw
z#F9kB2nZW=J_eNbAnAmG53Hv+4|M5fVs<KjYH4y#W=bk(RHYy>ITbYe2MR8vi3djZ
z;>x_F%={{F@PhJ*E@%yM4ruNW795}wk*&BYF)0bMj|#r6AE~*9TvUNof@2{ku^hEx
z1WSQE4zjAaBrzB1R&kI$oF$3i{g(xm?4Yx<^U{k!l?24m=)-W_pzA?0^YV);^HRZq
zo|~Cml%JiLR|Gm10-^`B)vhEp6?B~dc=LExCZbt~7!u<x0iDGNIuXgx($W+$-H#js
z>?Ns1sa4sD%!vgBh|(S9#7dYFHgLZJ+2=4BaEmw@bcb4TCMZ_Q(h;pE2ACpnF$3w`
zz#IVa2H1XZL_uVA6LShsk06G+5ghmhIr$~5a07%`8DP7OL75uV9)Zp{gT{p!P?tC%
zViV>jaGMWgB4|fydMaX^9KMGaT={@<HFB#1+{lJH3VDqmth7e*7Z>8*47j5i;9<g2
znV5^*>t!uTEzY*&hxE)dVF#tb$~Vw0Iq(7n9KsOw5@_ln%gU3Bi$OgiNP+=%8NkI5
zC^bTKfzvCvy_;xgSczzwaUq&!;M@yqUO`KEh-PrY1ZxIOs+J-pcNAsd7%NFkLRvZp
zIj;`ZLS|rqm?sQ5ZU{Vlq6_L~gRgsrxSau}h!s4!4qGM1zyP^P0^HOBMLwuH0{ana
zCVK&7KQkg$*cg$fhM|p#l8oT|v=a3DQ(;+wk&%Ikw<IGmC$qRXKQA{m2RtMQu6sZe
zF>nX+m1KZAf|=Qnt$N_FP0C43&IVmqjF@)-&mMt>LO>}9O%J%tE-oob1C=3&?92`;
z;ZeFg93>g4premUI1@ABQ`#`saKk2_VQm-WW(v6R3fIm7I&mG;1w-ui;baDFHHELu
zLyUBR)?mY|<pV7ZNr4_nh*BBAjRyM%er_>55)k|8;VQu`QE=e`PSjv;fYK>k0obVg
zyi`!is07J?m4Ipo2Dln<ZHBs#iV4(D0xRW&tq(wJqk+tVn*c5h5Jv^WT?|?}h@uc|
z6?n`_7kV2CTEz)B5}ZvS)AG8IL1dVz&};%%39%g9R@F@@MjBZ{ySoS8bpWLxxNdL(
z44Ki;g-k6n!pky9q6aM%gXLsKxIRwMxmVDG0bs=wsL()(YS0n@P%hU6HB*rGy|IE9
zOn?hWv_w^sng||pfEfuITZE+?9vDM6Cov6i?I9<q=LA}%3eLsQ!W+66SFj`_H7P$o
zJ3kGyOrSD9FBP01Kz-Q!V&roPLGjJVz`zYsUzAyrnVgshu2(?I$v~<>Jzm6-@Vtm6
zu_z0{AwGh%dqMHeS(1^Tn^>Hap8-y&1sVCE8^U1`iKuQlN;2|G(=$qpz_AWm_Xa))
z7G>8sTn)I-16lfk)ZRd(3W!PI;g#~t>`ch<0iY98z*|LO0Sj^-7u4FM{1VR8ih|4{
zP}>~lI`AYE1A9qkPHtjeu?%?12z(|f>_jNUW>Ij>0?sX<IYvfMp_`eT1z9iv+KrhA
zy4Vb6E)TR+f^Pq101YOBZbAg*N%)bKoF$o6pn+Qp3vj^YgUT9M!3w(Oivb+Qhz<b*
zLIXI0!E4--O4AT}kd`2VY(mli9<(e;L#|AjO0vK)0ZPA+wY$h|7q*fd(E3a87+GQp
z=-x0;xaop>Oo*UBG#Q}k!6v39<|S9+R>}_ExRsd0mYP|Tky^wIZ?5n#vobJ4JCcxI
zBy39vIG!Li5==KsYF<h{D1yOpg4BP2DPRLFLn_Hfgbrf;Elde-QEEwPQJ!voK?&%5
zBe-eo;MrsJmM2UX4`j3kv;d$u7qv)+DPb=u%FM%9Lc&p!pPQAPnF3ja2R?nfJh2j7
z6hM!K1l=M4@ee;EXom+QBNqcBC*)iy_;FaEBVIt`3ZR}UbZmjWB)=#<H50OgE<Lj(
zqcjORya!8>;1FcsEy*t`O07&RNzN=OsT2T}HA$((C7?UzAosCDEC;Q>Ey*t`DJ=#k
zG|*|0mAXbLh$GuML8%hd{K42t%)r1^Qk0sOR+*QV54q5?BrOk?AHfA(QD$;wat`Fw
zDDWxes6oh40#yJmv{Q4FQd4v*^Gi!glTzXFgQ#+#YQf14ax@L}o^+U%@ZuV(5}egC
zbJH^`K#gIDcUi!LbD$gpF4&<e!AT#!WGNlCiV$WnX!8^5*~akF32Fd%&LlH04Seh;
zhJI*a4EHW)ZhlcoC1~><qCJap_7Gg9P;n(_#hY#-XlPUyyvQ7(1-zmkRNtVqhj>bg
zGSgC%OA<j#alvs48%V<p`~vV?5U3~wt;(+il_`*5;$el(YcL~v6`(W8z*Q2+N>Kc;
zmK2p1mV!GokR|4b^TxPPyBlabDi|O-!395PP`)^|1ko^L2RB^NGbBU@xM%~-6~kf%
zmO3EPVBh9~)~P3FV7(9uq73X}a1m^T=xp<VJKLay0$Q;En!^H_jp_}UyFsIp@V!is
z0D~m=%BsA~#B5gZOa|PE3=AA4rFrS4#o3TcWfF@^5GTuXA}xwUI}U|`v!t{rDc?8I
zIh!LfuTmEjQix!Jw4b5P0)$F-kjmoJ5>R~taT)Sa;-FYVsO3z~NK6G6NuZnqQOypj
z@gTJkQaOvz0}f))I)ltS&;_8dA_tlu5b9Xcb4pV|S1mw{<z@q|kpo@B4BHb5Z&gF{
zB0?)S=#o6$V$cnHMKJT>t0NG~M8OR<@N^FN^lZqS4r22yWT!Ty1%qJ+Yhh_B7WcE4
zlvX6B=R*$p24#*!&~`9bOoBp>3p87iqFbI>lnO315M0Qis)!LrXr^Z^1?}_z_x=hJ
zOVBpB^OcrlgO2OXF3m1VErA?8m6?~81KK(c2{;hRSr(R=U6NlE-~+ZYGcUO)6|~4C
zF$dCK1+{-c>Oj6^Kqv;c&9gF#5<wH}pxx;CMTk@Z8eE3APT0#5b3ix6f=jWKti-(Z
zd{FYv%S+8cTJDahQ~AmgK`n;NynN8fefeCVb&22w9>}c<_Ois1)XbtpaCx1SnhR}>
zBP-!8OD)PvOfCg2;ep-Pkdt2yvb(4RxiSY;KOkRnmt}&C1RvK9HW$<ygB*`m42m6a
zC?KU<ma@#uB3|%>YAR?iXi91sEHXg@6J?p8Wd#M`G!4C1pcqvAK#UP$2W@2qA50G(
zqJniL!DS$5%^Cx?vo#plp{9bnG2n3l=oSdL%`g?<203y+4XuDK%PdIED=C3)&B`n;
z0BwH6P*a=_N`v5%5p)eBD8Yl>kFu<eqbw7m4xA8E%RqC#u)GD$yDVjyCHY|K#Ju86
zPEc@z&5`0{fSmAyw8s~EVn1k17-QcRtO!M$1OT;QKxVR+<tAq&=0L{tKs}NC;!M!-
zb}-jK8ZVq>`8lPzshN2te8tH{si}F;K}+QIMaXLMi@>c_SVI&R)SxuMQf^QLnO7;u
zs4UJ*E@lShOt9Cum_di}fzk`8%*QD8z&gRvSeyfz3@^^eFGnnM=Y}nF2c6oEZD9ff
zXL({#Vo7OkB4p(Ts2o7LtpH`n8le>H1-Br7u$Ctl6;*O47AI$B!u$#L1&H7+PfaW;
zF3p1k7FT*|9_T2f6qI37&hpfxq>R$y)Dm#k!P=xiACf}o0WTpy(gPYP(Jjpc=S+|b
zK(!^vnFt+VTflqWAR{CgN?FT67vzFdZelUYg+=A5MR}=3>?xU*i8=Y{h%yyX1o1+Y
zq@<=7<>!}hfp&F4DgZ?D2y(|EQnv!;MDFs;oE%-yfz#QLrP7egm%*3WA*UREkh;vo
zT=2s7<RVB{J2ek-rw_=lV1I*4U38`3re{uSMJiH}3#w!p85q!&vKCZ=4hDjl#lXN2
z%fZFK!O6hE!NkGA$iczD!Op_L&cwma$N}0T!ob1G%E8LQ!OG0R%7n2~golHXn}d;y
zgOL-Ym64r;k&T0qm4lH5b<aNROky?$c2>~wpzO#KzFZ7!oD6In3~cO-Z0rndYz%Cy
zENraIY^+Rdtc+}|peu~nm_cVngR69K5dbM3g&0@_8CV1uSoj%O_!wAt8CiH4Sa=v%
zxEWZu7+5$NSU4D1*jZWFSy<SaS=gCa*cn+so6{M=`_ma%K(j`uJJTWa9<YLgqdYUO
zq%1Y31U#ZxP?VWhqMMk9Tp)0jXO@&?<rilrW`LV`i8-l7pp8Yaq6J#eAt?iwz_2YD
zp!OAN>B?Q6m6DN|o0(IRp9ijb!Kpd1AQM)XVN01D<)H0Ix|#Vbpp9Cn26B|==cFa3
zq*j3IX7ET-VhZS#%~F)J<>AU$K`9e$pDjyyX)<Kh4`hx2k*ye5D-w&!GQgcF*s=s&
z&<Z11q6Q5ggOz|=-k=JxAQ9<!CD>AM*r+VTIB-yc)+?nJBj!Xoq0Kl@uLxWpg8Br|
z@P%jt=YH@Yb_)2|JW%fylE$I=0HRDHC$%CoIWb2UdU`B)cM52q9g>^bDpFE&3Nqj&
zaW?qeKGX~dRRa!J(4ukV5e&5WXRAmp%FoN^Ey&Ev11U>R1osvojsvyhD>8HP@{<#b
zSwM>fSU~j|SdI@gT!B~ufxMytROx~n&Y;2ow9pweB$Az|3%!2;+Dk9WOiBXnN`ZL|
z<O8-!gN#ap4E+0oxGPhNL3fX4rlc0}7Nw@AR=|z{Kuun3mANIwRpsF0brN$EtMc<e
zn<G<7lS_0#$*ia(vlx6bJ=i-8ph-elkqFfZj_ahN{A`pFeW)b3nFQVpS&^Fq3sVNr
zkse4xLl75$qpBh|2Q=7_pOT7L!3U}IV7(U5>g8OQvP{UP$Lz!s&`C(J&;ixb;GoPe
zNkk|r$Sli8Iu8eY{v4>u07_nv32eyF5l3ZdZcct)UMhIpFe|YjF)y_^RTs3EFE0h<
zBs%6Q(+mM{Lj-*3Q&DPhX-)|!Y9OHmP1I~viAnj%`QWk#zTb)k)S&?@6GmSn0UkGl
zjhw)yc%T^zrMu2nm6(~5m<Ki()S3k!4u=-45G9aITa=jsy37o0E0|!bN-QYJOqK%m
z;vp5SZb4>2D!7jd8gB>f@&YRa5$sioMP;RV*_<V%1v#Ke1muGVIjd5Wv%xct*w2GS
z$b*}S#i<p@x>>8z^D~OTwRv)J8LAK1tI9KTG82oz%l;F~a=?9A&{D*le8|!|&~d0B
z_c4I(kVal4%K*~~E~-H%>K0?J(1xi2*Saa0#mUGkC1H|a12Xb+QY&EtaPUY5bs8bb
z2BsKXdVw47pdbX@+5t=OutE}+b5L{?rGhIHP^khc65u|9pZNr`5~c&3pFk@gL48=z
z)Ez`Q2Y6-<GD(55hzzC=9QY;qD6^$7Ij|>@&rnA6_%J;Q&ZXcZQ^8GBSjGeOjG*xa
zv8pIF6^k4=#g>+&>6YY!*KWg<Alhg!M~Q>0O=#Lottfy+I%4N3H)!w$aRmeNmQnC7
YItF+$fS3htgn`$x!pwr%&cMI`033hf4*&oF

literal 0
HcmV?d00001

diff --git a/pkgs/development/compilers/elm/update.sh b/pkgs/development/compilers/elm/update.sh
index 920b95e5ad95..c2500b462adf 100755
--- a/pkgs/development/compilers/elm/update.sh
+++ b/pkgs/development/compilers/elm/update.sh
@@ -1,8 +1,9 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -p cabal2nix elm2nix -i bash ../../..
 
-cabal2nix https://github.com/elm/compiler --revision d5cbc41aac23da463236bbc250933d037da4055a > packages/elm.nix
-elm2nix snapshot > versions.dat
-pushd "$(nix-build -A elmPackages.elm.src --no-out-link ../../../..)/ui/browser"
+cabal2nix https://github.com/elm/compiler --revision c9aefb6230f5e0bda03205ab0499f6e4af924495 > packages/elm.nix
+echo "need to manually copy registry.dat from an existing elm project"
+#elm2nix snapshot > registry.dat
+pushd "$(nix-build -A elmPackages.elm.src --no-out-link ../../../..)/reactor"
   elm2nix convert > $OLDPWD/packages/elm-srcs.nix
 popd
diff --git a/pkgs/development/compilers/elm/versions.dat b/pkgs/development/compilers/elm/versions.dat
deleted file mode 100644
index 9dcfd8a2808f666b0cff1a54b79a6543e46451d9..0000000000000000000000000000000000000000
GIT binary patch
literal 0
HcmV?d00001

literal 94810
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

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
index 792107472606..5c54a90ce7e7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
@@ -66,6 +66,7 @@ self: super: {
   th-expand-syns = doJailbreak super.th-expand-syns;
   # TODO: remove when upstream accepts https://github.com/snapframework/io-streams-haproxy/pull/17
   io-streams-haproxy = doJailbreak super.io-streams-haproxy; # base >=4.5 && <4.13
+  snap-server = doJailbreak super.snap-server;
 
   # use latest version to fix the build
   generics-sop = self.generics-sop_0_5_0_0;
@@ -106,6 +107,15 @@ self: super: {
     url = "https://github.com/simonmar/alex/commit/deaae6eddef5186bfd0e42e2c3ced39e26afa4d6.patch";
     sha256 = "1v40gmnw4lqyk271wngdwz8whpfdhmza58srbkka8icwwwrck3l5";
   });
+  # https://github.com/snapframework/snap-core/issues/288
+  snap-core = overrideCabal super.snap-core (drv: { prePatch = "substituteInPlace src/Snap/Internal/Core.hs --replace 'fail   = Fail.fail' ''"; });
+  # needs a release
+  json = overrideCabal super.json (drv: { prePatch = "substituteInPlace json.cabal --replace '4.13' '4.14'"; patches = [(
+    pkgs.fetchpatch {
+      url = "https://github.com/GaloisInc/json/commit/9d36ca5d865be7e4b2126b68a444b901941d2492.patch";
+      sha256 = "0vyi5nbivkqg6zngq7rb3wwcj9043m4hmyk155nrcddl8j2smfzv";
+    }
+  )]; });
 
   # Upstream ships a broken Setup.hs file.
   csv = overrideCabal super.csv (drv: { prePatch = "rm Setup.hs"; });
