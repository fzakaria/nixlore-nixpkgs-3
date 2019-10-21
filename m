From: "Brian Hicks" <brian@brianthicks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm: 0.19.0 -> 0.19.1
Date: Mon, 21 Oct 2019 13:42:46 +0000
Message-ID: <71534.patch.c1621cb9578a@nixpkgs.nixlore.dev>
In-Reply-To: <71534@nixpkgs.nixlore.dev>
References: <71534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71534/commits/c1621cb9578a0e4da2d8e6def6012f607a185b57
X-GitHub-Login: BrianHicks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |   6 ---
 .../compilers/elm/packages/elm-srcs.nix       |  38 +++++++++++-------
 .../compilers/elm/packages/elm.nix            |  24 +++++------
 pkgs/development/compilers/elm/update.sh      |   4 +-
 pkgs/development/compilers/elm/versions.dat   | Bin 94810 -> 112421 bytes
 5 files changed, 38 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 6949f6e3b2ad..3feef5cf4c4d 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -14,12 +14,6 @@ let
                 elmPackages = (import ./packages/elm-srcs.nix);
                 versionsDat = ./versions.dat;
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
diff --git a/pkgs/development/compilers/elm/update.sh b/pkgs/development/compilers/elm/update.sh
index 920b95e5ad95..5e86b92cb1df 100755
--- a/pkgs/development/compilers/elm/update.sh
+++ b/pkgs/development/compilers/elm/update.sh
@@ -1,8 +1,8 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -p cabal2nix elm2nix -i bash ../../..
 
-cabal2nix https://github.com/elm/compiler --revision d5cbc41aac23da463236bbc250933d037da4055a > packages/elm.nix
+cabal2nix https://github.com/elm/compiler --revision c9aefb6230f5e0bda03205ab0499f6e4af924495 > packages/elm.nix
 elm2nix snapshot > versions.dat
-pushd "$(nix-build -A elmPackages.elm.src --no-out-link ../../../..)/ui/browser"
+pushd "$(nix-build -A elmPackages.elm.src --no-out-link ../../../..)/reactor"
   elm2nix convert > $OLDPWD/packages/elm-srcs.nix
 popd
diff --git a/pkgs/development/compilers/elm/versions.dat b/pkgs/development/compilers/elm/versions.dat
index 9dcfd8a2808f666b0cff1a54b79a6543e46451d9..cdd15fb0f0cc9dda253bd79aff2cfa95e51ea37c 100644
GIT binary patch
delta 14436
zcmcchgmvjVHUS1OQ1Jm%4D7ZO1=J=p&ljBNF2c;j%sNp(Wa0zXjU~N|lfRwgoBU{%
z&}31jBa&>6McEmNxez@JT&X#^y2%;&MJdJ86D%2}H{WD>$2>XGhI{hNQ#_MTYjRFj
zWfKw+0jVl3Day=C*G(@<EXYXBO`Uu(SaR}JHf1q(Mg|5Z5MpFvWME=sWMX7uVq~7o
z&3;dW%{etMr6>t%7dyz5<Y^9!qLcGE`6vHm7o2?fhScO+oPv{$IMy+8O@7EB%E83M
zz{JeJ#4`CIyToK(PLatsUhqynyN7qO^<U1(Gq?pNyK>e||1QZWIJsvr?__Om{>iU6
zjZDNrMi-^#B$j06=OyOorX-dmCM6c9!fa+_U|?iqU<3gsMkWSEkTWMw;Fg#y!{yHn
z4ui7P<dXcN>5V*$a+7ay3T)2i@@Aa;BSr*l=XLH)(p=6NMVZAV`2`sPP*XWTmgXiF
zWlv_jBBBZj0;m+XbAC!{kxOb`US=^=h##bS`WqWYS!oXE{JiAE5*Kf%6gNn!BtIoT
zvv_jiMajvXJgSo|+yp1@;n9}lfQBwOXqg!pm>C$E85vj@7$*PXxhuf$no?Sln3<QG
znpfiE8Rj~j*NRbQdKwp_Ag0uOcSh;ym8Oi`ldtn8P5x2JH<_PLZ1T6|@{CNAZTSNE
zctNg6&Q49qEXgl2ojmccC^sVmD6p6r7+Dx5C-O^8?&Fi2{C%~^<P3h{$rt!yr!O>T
zRG8e!$UV854<x`k*@!=akz?{h4q;{nMyAPv{4)IfMX9;@C8@easm1xFMah#5)kHQg
z<u_qs<eSXvA|c4ez`(}9$i~3L#=y+Zz`)Kp*-%JkvW(ClDK7WKqQsQ^VgmznXfW}C
z99UeIK0Vi#QF8K1VcyBA!oriK<M<|53-fLc5Z=JZ#R*c9mRgdWG1*X9ev;^+$?fYz
zCUc01O@1aSI9YuXh`n!ekb&sr8)Bw{sYNBJNtIC3SyJ;#Co38X%d>l+hzpb!<>)4r
zX6B@%7U>q`luo`FEH#-&TxNQNA)|zhM}AIjX>m5x4F2Ns#PsykBHfhK<ouM$A38-Q
zn~AR!Vgn^VPy%FvBoZdZ$?L==_;{0w^2>`;i*!>fN{SLEKMa(Z{7qbO^7Gw%lfQ`z
zO*WDEIbFqpQE;-xcah24#04M`R8*RmTAZ9%kUF`LOKh^7q~7Fj;)0wdMTvREY57ID
zlOOCB-RvVN#U#KAO*o(^WMX1u*jy}a$*9B)5rrfq76t|uMg|r}MiwRp7G?%k1_o9J
z#>snR(iyoXe_SKV0g4$$26l$ccCx;VT%10s#W|^!K8cx=_g)vDZpp>Sy}4VCn~_my
z@^pDE9yX9l26hHUc1DKD2j%rAho%cmQeb0e0h!9cHkn1iS%uFxv8W_7FF3d)wLGz?
z1Qu$bNK4L7Nln&Gsw|n@xI|>LyTTPlkiR$UDE(w%6q&51Zpp|w`J=Mr<TCZ2?98C7
z%)m7HgR<1-$r|a5vRt45W(1W&%nYEs!NR}@@eC^i6B}5YmX-@R$^X?6oZO{lCLowm
zQc|E>T996pn3AenoH033N@Vgm9f8RQv=%UyOit9^QqRWBz{bMB#>&9P#=yqL$i~LR
z#>ULX&cMdOz{bJI#>v3O#lXhRz{btU#>2qI%fQCV$i~OO#?Qbez`!QRz$V1NCd|Ml
z%*ZCfz$U`TCd$Aj#=s`dz$VVfCeFkr!N4ZL$R^3aCdI%e#mFYjz$U}MCd<Gk%g83j
zz$VYYt^vvo4D5`I?2Jt8jLhteEbL4S>`aX8%na--4D2k7?5qszYz*w|lMA&ZHtXnA
zGAe=#vczOi83+wpSRw$I9!!jr`*eMTgh9cbo|v1en_66)npcvUI6aVwQDX9RUB1b;
zbUhi>rz`L=N=&xVGgAj85K!i40woiqG{VZj#LB?T#=yYF$iT+LFu6!CZnEbgL0OJ~
z#Kh!m*SvJ7_243<G*dSvGchNB^2RN~lUL~p@PkW2kZ4hUK}vr4^g>fcVNsEQ#Jt4x
z%>0tfV)xYiqV&wfl+5DE`NtI}%iibJz$y#1ga_oGl*E$MlFZ!cjRlOtlkfF&PQI<z
zHF=7e$YgPS-pS4S{`G;GA&$Y$P%Ru8i6zMynR$g!zA`BNfHDdLH2uJH1rs9+GXo0?
zC~vSaFt9T)a4;}%Ffwp5FmN(5a56D)GBa>7FmN$2axpS+Gca&7Fmf|6aWgV-GcoWm
zFz_-k@G&s(F*5LRFfs5mFz_=lPClh?t;7?Qn3Lw0UsRHjo0tc6130Xz^7C_b3v%*H
zAeAwz!3`!&?%>R#%+liElEk7Ss9I5wmkSb$i_7ziQgn+;ic<5^OERVh8Z!#3;80y$
zkeHmBqFa<&kXn*C{h|z`m<$$!!R2RhK~Cc2hk3%2?;1^nl&C4Gg{7&JAM6&JoM0TF
zAPBZSBR?-yH?K4|DYXbz#R)-zaq`4h5)w=d98919;$i}a1rq}=69XR;1OMb%#&MHh
ztreWiY?2PH+(3C5jF~`{8#MP$t~F7e{Op4G<_#tiOrVlheDVr2fys}}TtRg|-(=Q#
z{F|N3*Dz1-;9(S>+-xPjS<-qrlQL&`MrKZGNKt7iG@!svEzZr)FUim?PA<yN$(dZp
zB`V7mSz4Lsm|2xro(NUQlapCoqFY{+SWqxsFpE)q@&Q}l=@qJs0^E?=mW6?lg>kcz
zof|Ww_~cASCuUYArpc=v^`~cQG73(9;V3r!nLDE(KPbO}8XAx$2J_?xj<S>A?30)-
ztIx<a`GuqC<n%+*lVW)$zi^CX<d|H4LyU=$VRE?BYIYuI&@r-zaX=CuBhzFF=N!)D
zjM9?q%%a4+$%*$ACs%Os<#8p##h{KC&rK{zEy_&H(M`_JEy&MH%_}L^P0fL|@xav&
zIEcZGGf?XXs*xixC9yQUG!<473xQ&`xF9hvFBP1uGV{_w;WfF*IZci;F)cGCH9fBs
zW-PcmPAbjGP0Y)z0@Za~2qn|~-58}oRRoWEVp@JtYHl8^nw7@p*7DS($rn$FO@86r
zFu7wjFC+8j0+$rV$u9y0Crh{qOm}x@l$h+>$+ua;&4W=updi1vB)urLxI{NOCo?r~
za-y2}<Un@~MuEvy?&=)u49x6|4D3vkSG!5Flq42sPtNy~nEcXRbn;&Jq<X=`oYacM
zyp*EUg3PkilGH?4N&%OOi8<-1Nkxg7$&gkqG?W+_p$rBFoZ7){!Th2WSV)2r0;sZw
z7Q9SQ6DG@hyb}etra=W(QDR<ts%}AMa&~Ib<OPeQb-5CAa`JU^Q&Tcw=~4<5BdNu@
z#hJMUIjOpZrKv@gpbVdxmp<vW#N^)|^3(rBF^Wvq_S`DYo|sdTRa^?ojo@-IF|%m0
zy{5P@njFZvAo0x)JZqRHv+NWCw>sQ>^1#jQ`ekC1-F(C#4dddn^rZZx>4AofBGd0H
zFmi!pCg1jvV&??64jHCz6k`--Vq%#5)92yz3Q<OJefGq>yu|d3OsJnZQu0!CLD>t+
z2Q@)JsgZ$+kpYysCI_sO-2BdW2IFK8eqJ7EpfNEpF)>cQ;4d<HgMZ58f*@AT<ebFf
z;=IJ%)X9w3#U^tEM1qP1zRB7_Vw0N!X7CGu0t(aug0{W-|4OlgY++<%n*1?Pbh1>S
z6eG`M(?CULCPpTZ!4l#i9T_FLIgs|3Zf0IdYEfQd4yXw=`DY;S<PH9;JYadK%yhwE
zMv=*UfjpD50&`TrMP+VgMJB8O2W2ye>!Fnh1H=Q@0!_K{QWHyba}q1_OTh)}f&kvh
zY(e#tBW)BWU-##oye7zRvO@qbD+|avu>WrO^Gt4=B{aFlk9)FCFyCg5U>3&dtg?(E
zlb3}EP1Xq!<pOmKATcnxzEKP$yg4_-ospkEskA6BCBHmRH#sA*sAO^@qwr*bFrLX<
zLS-jwKIP^B2MQAd!{mpdp^)+lT=9YWZcLLGgo;3_=akgq?2`Nf-Nb^)hJ3=4AA|``
z4h{1X1o;tOzJUtt$@4=+r>B`R%1wR{W)Eqhre~I9lqTtx8BhKfDmPg^+(i!2JOkST
z?%**qGBGoOnxTv!OE))!$FOj)7bj<==H#YMZmbt!WSaaYT59s0Xl`&<=xekfD@#d!
ze!=92i^V2?i`JYRRUkO|Yqa3x6^jKYS8(x9&Wz#TY!%bPJiS<*QEc-1nLLy4C&*7`
zOb}t@oh}%}C^lIqftw9vAp_&&`w3E$@29X%4oeW_;)ImEj0{ZE_qj7lPIgO?m^>>%
zkWpyzh9v39#}g!&nHd?tI@)W5CU>9XoBS+c=Hy>4AX;L2vK^zy<ZX%eyx{6PGex&J
zHL)mpI%5)}*yLvk!jr!yN-zpe=1bDz1ov(j*qI<^86>iD<R%t_I(>PQKbDG4?n)FE
z69c74n5b@fYEp52a&{^>#mFWKPYz0wfkXgOSAuzRW1`ID8A;-kGi-S$?@8ikW`x@C
zG-(r9O!k@(*!5?V<H4DGPZBREx7w!|2qR(>6qO91+z3{hpUOIUcFH_PuE|!Z(#$MS
z@8_q=Gm1~{Pqks^1+{D#c_%Zb%1nNms>UccnJ3Ld2-MPHU<5UG7#aB(nfMr)C)=mU
zb5(#cSZZmiso7*jak0tI6NDz`r8P}vDHNH^m~O7cm6VfNT%1;#lLM<EBtW46PP<vf
zpg@4tX_FJx#3oy$e`NHUtd+6FTZ)lEijh%@kx7b?S&ETGijh?c)Qo13W?+<NV3KBF
zmS$j)W?+?OV1t%BY)Sc<iFvRl6i;qxPDy4?W?p(};$*|g!d#q5`Q=H887cXxlk=xb
zO<ul8L>eIkHG(TAGZ);I1x1R;<YyTZjo6cl67y2vjt3XIDfytx4sQj6>H<)vfs8&d
zPR`G)RN_r4%1q4DEl(`T&dh_A*x)o&P?VpXno?Rc*-%Y*@{3GuP!D#qVwM-9G<R}h
zPG){yv2J2P0n9;(1qHhKNm-K*?iW?SBF~dmoS&Cikf{sm?tsEy5z`FJ9=h=4?Ch5^
zoXLp=1(ir`B(U>JGj)^mb0)`sl2gD?0B#YKX6okWrKThnWl#PXBRx4J$7k}7Qh~|M
zIiie)prTDAIkBh!HZTLKhd_fhlM7{pC$G*~#wa*BC|8|_oq>si0o2ImVqn-@nR|*!
zP7#zSlJfIQic5+T3v`Q15{pVwi*!MmCACO*vfUQ3$p!`6>e-VsGC@5_Xz;M)WER6}
zQb9;Q2bIvE0uNmFFfcMRFoEhIa37VGk%5(wk(H5&m64g1k%bl1hXfnMnVgZIpO>AQ
z2&>(}Wq(m>Nf9i~GC>TVe7`_-^87II%@T#j*rZsKbMmvYz$P#-fD=Y?aj|ZCQD(|y
z!v|uM?JM{uzbzM<tnpoRGGB#~474DEI1o}$fn3MH%)-F1*}Q_0k(VbqKQk}CKsP5p
zJuz?cgeryU{UVIqvRujexw-jyxtVz>P|Ls_!Q|r9ih?3gZKjB+0vuJz#bvswd7$u`
ze6c`$vsGmos58H@N|zJTuVZImn0&8FQbIf_F)1|%)S}c)EG|whDF%&$q-W-V+J>8-
zR#h=gz8NgIIk$E>3paO8YFTPtaYjjMCb(ZWnY~GR@|8@H$;M5c;Px~Rcr*z*?l76B
zS#I-(CND;Au9Vc|oYcJH%>2B`tL$Va``_c<Y}LZg$jCq0t5uN)G(Z9AiZL@ze$Xn-
z3l2`u*c+&(o4j$Q#N_9#B3xj9=cnc-rA{~GVicZyvqgjh99IR2>7a21kig{Qmjx$J
zZ(TF_=uU;nCT)t7wM6)2nNxCMQ3>ucWag%Ul4YuHNoFo+q(xK)Nd>s6QBagvQleXs
zSX7)^G`ZJIT17M^KQXVeBqK8~JuSZ|CAB0YJ0~ADFvL-umzbQLG~G~_QDkyLTMWeg
zpsspZYHlGY94D`9Gm>FT$uCYUN`uBCIKPz?rKakZWu}%--{8V1qR$MKV_-m43vSF*
zrk3a?=H-`UfJUnFb8<5CCOaOIocy3IWpYIx@8nz_&dK5Jt(@RcN(Z&=`~Qk@gVGx#
z18CTlX)<Gn_~tw9Czxb7Qp%E2i?UO5pw@BcW+oTqXD8+rrRITB)Z`moJd-zciLiqP
ze;FAVr#r|pifz8p#la}UlA4lT2Gs@*sr1ym)S}E}-IUDa=^y18MK(X|-pC@!lA4(f
zD+NSAr4*#yma041u2XjMqzR|Ml@+KZS~JmpvgT8%$tNeqfd{paic;pyCX*5w8Tlqp
zn=Hoz8Sw!PN-!`^zBom0^QFm;89^;lK1RmP2d7?VVdR>es4c_DJo(^M+36L&j1rUY
z&uU`io18RTg%v!&F?r!Uxyg%XPi7RF+@C5j*?*2GCkLn>%gDjRG+AM;%;ttU0*sUU
z)Y&KhTg^N9<W$kg?x%PspY-ROe1DGU<Y#mH7zHNxpAwtgJx`pOg@F;IW%9mxu8e$>
zKgx?vmYgrd#L5V=W3$J6OUCI33K+#FznCvEdDQ~m$%|!0#KG~BnFq>e(D35`)qT_X
zvlt~O8!Qsoe06~$vm`j>7boYJ<RrrLJ2;I`Z**rApZsm{d<n3UlKj$~{8IQ3I7@O;
z{^XCH!ZO$-+0%0J6H5%uzzK2c5}nB>J^3bYu;H9Mb&2@qmrKl;Me>UC(_p0^M`|8u
zyfJyQ;!~x~vMab56*IF-GGX09aPOv|D8D2>IUh7|nwFMYR16y2l;%n;0=XGfBSHPg
znOIz$pR8L9s!oL`tFBa;{Cqe6=FpXkSSP=~C^q@U2cgZc)}3aVT(?<#vcVOx$vzLc
zCr{WSv-#rYct$1ew4D6%oW#6z-Q;AbdEk+y#L|?^d~gR2(hQrnO=z;yR%=LaCaEaD
zBqwuvpdq8&WROJdRzY@fGl+q4`oRQ7VUQqX%p)x)u_Se};&<uE)3ymu-m%q$16)~U
z7G;8))COCHAjM5~Zfas4ObF5fE=Vj&1W%JpP7D>Ee0!@PL~C(I;^c%-k;%8Wdh>yE
zMoDH~rEX?kTFzuaR?+G4DU6&T>nE#i3jkLJ&_)@!l0uBcF)&Z=-?m$hH?1f!FFCb1
zIlrhRvkK~ea5^X~O)Z`NP?u3;v-kFDMoG@J(&Ccr%$!76D+8PWp#8$h$94pWfbuZZ
zE=C4sMn;fblNEOwGjdP&7i1LWVPs=qWMc%C6AX-ti+3_k&Q#-*<4sR3DaqF@t}HG|
z&4n2awm-3;AZK#mIWYySO2Bg+pb9H74_rp`p{knv@4N(PpccFN;93jZN3zqDP)5}W
z4FYfy0JU~>Gg1>lL-3*s*jx%OTfxc-5+^TQDk6#1Fi?z7Uf&}wjZ;>)c=Cd!qEcAp
z!Sh{{^(Tv}W0e+!xC_*<frLlOWJ5QJ$*Xs9Pww0$I9cq1$mZ3%M41>RCm-BnDF_;d
zWCpcJK&=!e23F?DKlkV`icC%n6P}(C!>FRj&A`Y54Fd*_^vq;XCWRHSEG3yKm6I2o
z5eJzt*<x=w8yl$n&z|1x$tbG;YM(-47t}q2k9KgRgL>SlMah%-L}Vua?BrH}i$LuG
zhc&p*U6fi}no}}4(M3WQT@g5>i$DX2#U;>cdHvoDM)Ao9_sC2(*(WH*%mf<r1C`!L
z?Ju^;7xzhTj@xI!IC<w{!O2VZhl1(@e(=y3Y#xu1d9u)fUjpDktCY;-5=alec=Eyh
z5|e))P?)@P1OMco2ZY7Mz<IGSN4F$j7ZlnBiOJcC>EQOY+QDF0e;3pY0!dH5=*cKN
zIqhJ_^kcq^0+S1PSSB+aQWgMp-xwI#8JO4^!DGOal@Ena_LwO=(Nl6V$6@}-a}O=z
z;m$}cN-oVwE!IuWoDQ09n|$Fup8~QdG~mF4O)$li`}8Gc1T#{Lauf5)Qj3Z~jm?r&
z*r)<iW&x<xJlWy!!^uDQ^G<&l&L}+D?nu#O*I9x>49wucY0&62D+42_>YM!Wm@H&0
z#4rWaI!Vk;Etw7;(EN2wWb*SPqL3;S+=FBU&zMYZJSsg|@u)a>w5{W)$mFP_BH%e)
z&_DrbJ{Qzl22JWRFidVd>Na_~v&iHdM{~h6NO{(=uah-=`B=ei2#{ey;0P(r%Pc8|
z#7G&qgEcwpc<bcnxA-RiJ<crxYA-{=f-^HYGX>nLoSb-1boyOCMybjCClsb1;$)PX
z+;T!{bNGpLW^wk+yuAFxGFW=%OUf_JOG!<c-YCK-Ir-ITzR71!JFtUCL>L(+pG}b5
ztb8VpQGhM8EHS035@Hbpd(t!!M$yTuWqBqyo;8u?%1TU1EJ`dcNriO@!KD|dsWtij
zZn4Q*&u-%6$VyDk&M2@no&0x)<n$j2jDn(YA*iXW1&KMC(-SorB{!#^ThBPTuSjb0
z$MYhS?JlT+Xm&PGiYqpr{4qvmbLs_d=E*NU@*0CmSa4Ei0TruYlQ^@|a#QotQ*&Tt
zDYzY)lbKfn8ne$YntsrmQCbW`6}ZhX*=CER61skH8Y@Z#`3GV`322N~2Gazv9Vw|v
zrRkut6&ZAMxWV$Jd8Ngv-~vh(!vr3vEg&-{Z`>jxhi(KfQ~}hGk1^6B>{;nWsd?}Y
z6}Ztb{ecCe`1B|*Mv=`em$eut&-g4bxgd;f^55_5n@?P+WRhUb%1X?GwL-u?FDS~)
zD@g-avrgCj82Khoye`MX44%vcg)sx;=JnT4FuCx9+EF>F6}qVN75tFNP*AA{UUdNK
zbb)I?W=1BEc1BRf0_7@D{Wm%6R{rF;Tau90L26-XVh*^xj=Lo}ne~DoIA1|(QIJ*!
z#>wHg6eeE_6ap_Ih`S{TX&Mx#=4PfB<(C$~^iDr6#V9seB9xaGQUXF|nb;>Y-j>*W
z<<>gp$sE@OCima#njB;xGFj`s&g65I(v$P<D^Ip+mfgJKelQ~=@8mxZ6xmo9nOGQ^
zCkH$f=Lgr4;0eB*{PfJ^$p_VhCr3Qw=LDzk%v^BMCo(zWp~z&*hk6jvlFS@%*$fh%
zi9B8h%KYH2GAvw}nI=0vlHRQTh?9|#YqH^EQBKHu4<<&I$&8PsSXoM{GQknD+3&Fq
zBL_QpASbnGvce?k$+=Gy7zHQyJ<;NX1S&fN!{!}NJQxkZbwqM%P7b(t49*YW2{!1A
zE@;gI11LsVL8}Eovv89QpGi(v0Zooq<neMsDlcXR29U5QxP1fb8bZwypDcJyQ3a$9
zHXzT$$PDiDFfxGvGZPaFc-aZq2tjb`te`lxG$kK2x|5#^9?GzICJdG+E`g_80q|U@
z1ZcDxR2G9q&>*qT0&*`i$UT#u@iU4}7I>y82TESx#vC(9EekUPD>DNdGXpy_0|zq$
z=VZfY9k6B}c=`xb_CmrIGM)@FjFmN`q$qW=;!{yJkY^YeL4snuxrrqix)@$QxJPpG
z>{onppe_t}Dh{gyKqgFn`b>yXX!4I|25jsM9PD7nNKSTqeo=-atEwWSG!Z_Q#SLyV
zrGgeL6i?sH$*4G4=*0v^p2;A)svWpDZ+a2R#LWW9S0HCk=6`*bgFQPZv8psXaq=%k
z)yX+7yp!*|mY-f}!zehJ^G%r;TXud?X-Ne%rofG+qS6x35Xt6-H`(lBY}u8G#ifQ&
zc~Fx~w=^dc+<2V)`tuiMuAIc;)S`mKyb@T^39f*WN{fmzOY(I~3sMp%ADkjS`Tmy$
zs?cdRP}o5d0zBVCA_lUurvGcZBzsO`Rbp-;tZv{2H!wim{mBMbr6-GjQvuH|i+$sp
z9Q92QwBkl+a@Dsa$-L5Hm@9Zu=N%vH7M*<ao4OolPF87pPGS*!(v2rMKQ}2eFR>&)
zvnUlblpuzogd?peF&R8*yXm_Uqda&#9ae>dMioKpnLrJ9(C8H-+vJ8HVw0y=Np8;l
zv6yl4@t^zx{KX}eIjOp7MTxno<@rU~pzhdYfnWa_xhD(!mSbXPnB4eVYO?$9`S6aP
z`5&RpJb%I&L6a=vlgs})a&hMB=9YrS6pAOm{vrjMiJZLSZ+bmTZelWQh)p!PC<R<y
z<zyx&mZYYDJ7F2nh=aE)85ofDh@k5M4R}Dcz-EfT?G#8U4Nt<5Y{oFTzmaWn#6P~t
zy8jZzIdT(oGV}7&U;`-Nw3Jmo`C*>O<fH!tHqZa(!8TnZmQkD?l<ydr8K&#AFiK4q
zV`bdI$Ugm{Eu-jUyC3Y+cQP{yO@GJAc!!aHdLA32v?FxdpMjARG}RB9=Z89wCl}P<
zE2>1Eu>;q;pxHgp&=G8M?_r>X95%&}@+22DPqTNw<n*8HjJ(_bvN0+#PA}(R6qv5h
z!6?TDntEnn+V0E27|JNalbf07ng?DTkp~NQaJinIkv};>O?>(yPR6Cmd6`a`Ik2%C
zQIKPFLCtjV92984J3X~{^4|h!DURGs6s2I3Kn>yK>4DCSlG7`=82P7%a51if%+!OY
zn~>``7Dk5Y1ze2c)AhL-w}GdpwtwSh)MR4h0hNm&r!%lHFiyAQWAv8c%`HmF%*`(@
z$w)<76jxGORFacAnRlJs_D()V1;*)8S&V$sx9~GYb93dE=4BVBCngr9OlQkyR6!BY
z&0>_9+{4HrkE99~DWDb?XaS&ZX;CI<L_-l%4Y-N~$C_?QWdUeugXngC0mc@l$=ede
z`50J0iH(sFR6#H^Oy4NTs4)G!5TiS2Kw`V9FrzzTJ$qhid2S*+3b>Lpit=+4LH!4)
zE3`l(!r%adw4I>|myrR|-GM|Z3j=6&1vIz`UVR0r`{650;0sH*7#ZPfOL!O<co-R6
zc^Daa7@0s5F^mknjEuZY47|*swI=)w3<4koo3duf%go4!I!ORL%m$ic%S{BQhe@v`
zrss$->hW;rWoGN9Cl=)<7H3R0oGCu}Wgd4uZ(e40W=W!MS$<A-K5Rr!C?l~LG{mW!
zoSz3;c!*g1fz*ox&D}!nWWZ_)Hz?4-6S}Fe(h`x^p-T=0KtaUF2=3P~vN1BUPoE^h
z7&rO!biwJzL>Ps)3yLzfGcpQJpDD&@z|73Zvi+nOV-3?}F$=-z>XM9n)8ix=XNrTn
z1fVty1E@*`y9-n+ZReI^{K6>0kzY`jSey>;05B)!7ES&?Q-T%T*qQ!AnsL!|b5}-T
zW>yA<>3K4Yl6>HFQ<|5VpQoFa2^qkcUMj;VH2s(i<3#QJs>;kf*jSVtC>a*#7nLL?
z<)rFD$nwmR4Bevqa$QLEH9bt0@r?#AD5W5k=FrLs)TUrWq#8!X?TK=XR*W({1&O6O
zx@kqJsfe{h;7T#GAZ>CZqsa6*@{AdB>;);hiFqloz7M#kjy5nRi>3zL2rExb(gmxV
zyj)Ixdbt84?{pyr#siZ%uJA%z9Mc~uFltTK@D-RY#mUGuU0j(_c)FP)qX?t=bZ<pQ
zCnGinX2eoJcz2nBkpncR!_2|J!ok4G!N|bD$jHIS#KFkS!8Dy;nNfQBaz)0%$&5-;
zlRdX^gH7Eop~UFO2xd;-7{n+(*;avTd!#a>JQE}L^h#AmX*STf6a&-tDXNTCjDop|
znXs+_E2yw5o*vJ|C=tP4P?U)zB~VaVky(tiP6nDz1wfGiu4kY@4xSfcW@Kb$0yWl{
znHiaxK`l^lq6BpdrXN;g?2+XtD9TSs)J=q~bpW?LQ;PBns`B$d^9EvY1=E)sGRlHW
zH*vTa)NU@2a}!G@AK(|8{#Bh(VtcweBPX*cdqGu!p`|5k^($8*XsmSlf^bIh=_j=q
zd8gNEF<J|=fkwlbK<#8u0tdHgrccmf6xn`Fi*XC1Bqykol~+)fSOv8UTqP!@=7PE(
zY63;6#i>PQsk*S?TBss$D$g`FG&2KDf`I1cG;t{fS74dN`7p(apk=AsyLA}*m_YOP
z(|_nO@^3fOXB1$ZEWQsk1;IW&%79UvnU#TYdZ7WM`ed^?eAAa1FiNqpg4S#@fds|2
zUo&95!2%k(7oWc0l+j)^KQA$_GBq&+>OS_2)SQCU$@g}P>v0toXQt;RmgU1+sM4T(
zmz<Mdnv$89SX8N7mYI^8uUn9lSeaS`9`|*@)C0~QIjM<hIjJSOxrwmZRq%`)Xcz?4
zO9!P3aJc|#c`#02Xvru!o!5*phf#HU6^Ig;9$>~OHT|C%<6&@L5EL<>wiy#6BlGl&
zmW&eHpP4f{Gf6`YMO35UUM6@{Z@ZlpBM-AEM{#0tMq*+bY($+UHMJydGQWj{JbQ6s
zSz=KNY?=@3Y;ZH9q$sg0HD~(A1V)MNUbc+ptkWOZGD<=_MobJ$(;1x@B?Z8dpH&Xa
zCc@JXJ29Fuu`^C{Vw9RL1gh{~`Y{T~gO(aq7MGMFR_KC@2FUt3-ID1GZ5f59XF4+q
zOm}l;{4dQ>oLyO1ln<Y25CA7sUC@f3$@zW~+g)84H!(BHPXFP~7&w{z5%2UF?u>lf
z<2)F>7(uPb=}$ZvMYo^uWVB*rRGH4~&6qq{{y94nBg6JIZ^k!}2I%xOU&aJRsp-dk
z89mt87+KjE*`_!8F-mXO@?*4RwB{`?&rB;x%}dYBONAHa;4%@^41gsX<QxuNl+3`e
zJ;9%mpHY&tBoVwusQ^}BvKNDf7Sf9+GhPv$Zg0oPyS*TQF@%YUk!iYqAfv?ehe3?%
zCads>PY(}a<ek1YnDG@GYi@o@V$Nj2P*EO8l!8a(*rzv!Fse?!=EKOx4xajCV%WYZ
zgi(T#k!SkpP)0>2R)*>QVT=--9EqhR8M>)CxziP68O0~pI`B`QFUiP0eS0{gARl-=
zd8#gSDh<@5pRN$WC@^{92VoviZws2(n7~F&cMD^zhIHZ~RUf!mfOI86O&Snu`od5~
ziOH8fih)P9rcV!J6rKJmj4|5;ocD_>^GXscbW@69ZAfsB1F1CwZ6ASmdN4t44Gm`u
zpKSe25aePt@S1l>8VB{>LH#O-+gKtP?a|!E1YLE@3hv#rF;0(*V0;M~mIbf80#B2I
zHV#a;h-5ULZXU@fAPQaqTb`Mn32DTE2GH~KCL1b<PtS>DoWjUEoiU10kquNPGB8a~
zjAE3SZWYBiL!7AuHXjepJH=(`x;goYDbpQt7)7UFiUR9Qk7iV1VrHHGKbldTl_fPV
zC4ahnGNa6Nju=KhcDCHa%$$<^$%e7g)7fJf`KK?8W<10wFg+!PQJ0yKi+TFQ7{*`V
zW^^h@C8#u1EGf!Nu1wB>4PJr=_CRygDY}*Ur6r|Fsi5wdJO`RGumeGp>7XSKsfm*l
z7fMN@DFNG)nVX(jF<D+)bn*jtPE~YMzyoWUd1;w>nI);Z>4`ZxsYR8OrGLm8f|?l&
zux28<HgG2<GcOHU7pOj!oL(Kvs4#hrjQI4bSVjS1A;|oXZX#&&jBajzN@~vJiGRh}
zAu-P~eQ_+~_sKK<3bTT2W1PM|j<J)Gce-Ufqaq6^wx_R)V-y2b?!wbK9T<70C&e@N
zPVT7ZWnyBS&X~w3Ih`+ok$-xa7NZ~|6GXr=fw4se+>1x8tXUX9Jq?hV&_(GG<xdkB
zgFqu?)3Xv71*gX+GX52ShDdTzDrnP8V$S4vFRAI?NsJ8&d}WC_p!M*1`MH_N*|1hK
zR|#mPDX5ADP4Z1Yoy2IU%v%OpDVSWElURhP`@uN}G$#pOcsIGxP-gm{Bt|<ama@!D
z*f0VwWF04Ha4sdaZ1P8A;qBJRjFOC)HHKaaqc|tH3`;G8j5JQqNMV$j{@tCCZ~CMZ
zMn`5&2FB@^Qy33U7EKW5ht^I^49wtxt?A2C8OtXtM~HKAmM0b^mXziu=1so$ND{Qn
zbGlI)qqaP6d1_)&acN$0a#3n3Y_fqXJv9&14@gM`FW#6Qo5m={jU2a%z9Oce1~jxx
zWnkbePfbe7C@qGMW`NhQA!z}XXu74Dp!NpHxE<gjE>NAy0NM-#bvC$}#lpa_T{|7r
z2h$MepT0Yj(M32LwBalh785K5pjpd8E-}UO{G7DJlvLQ55qP|(B(<VMH!-CwHLnD`
zcuHjYzf8uvj9k<2WHCyETkzkr7|WznQgaGm?Fev;73X9oXM@KbK?@t$*($&)CVyC`
zI9bY5aC>$(<5qAb#0y^iI^8grQDyS83w(@>(-U(UwLl|3g41W_GP=rgRF>xE<mctV
z@;SJO%1SIq%u6j!o!nP0EzMkI3bR@OG$IXNsSVm0Rhk3Z_ci@qE~7G|$aJPWMgtzm
z03r)`@4<GXJjP{=(*+6{Sy_`ROHzx$JD{fL6f*Kpzmd=AJh|!+*W|UbT+`<kF!E2g
z2CXZwTra@H#4!C}KBM^bB9MSi3di&~Ek-t0CeTRNbj2b@vFU3H7)2&Oza`Ac2pT*B
PwZFjP+n*IMmM{VUmjIj|

delta 4139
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
DGMsF3

