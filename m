From: "syhner" <71605633+syhner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pinentry_mac: migrate to by-name
Date: Thu, 24 Dec 2026 14:11:44 +0000
Message-ID: <606934.patch.b1c53ce75a3f@nixpkgs.nixlore.dev>
In-Reply-To: <606934@nixpkgs.nixlore.dev>
References: <606934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606934/commits/b1c53ce75a3fb39dcb1de349ca95c865c418771c
X-GitHub-Login: syhner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pi/pinentry_mac/gettext-0.25.patch        |  29 +++++
 .../mac/Main.nib/keyedobjects-101300.nib      | Bin 0 -> 974 bytes
 .../mac/Main.nib/keyedobjects.nib             | Bin 0 -> 1354 bytes
 .../mac/Pinentry.nib/keyedobjects-101300.nib  | Bin 0 -> 30534 bytes
 .../mac/Pinentry.nib/keyedobjects.nib         | Bin 0 -> 40674 bytes
 pkgs/by-name/pi/pinentry_mac/package.nix      | 119 ++++++++++++++++++
 pkgs/tools/security/pinentry/mac.nix          | 119 ------------------
 .../mac/Main.nib/keyedobjects-101300.nib      | Bin 974 -> 0 bytes
 .../pinentry/mac/Main.nib/keyedobjects.nib    | Bin 1354 -> 0 bytes
 .../mac/Pinentry.nib/keyedobjects-101300.nib  | Bin 30534 -> 0 bytes
 .../mac/Pinentry.nib/keyedobjects.nib         | Bin 40674 -> 0 bytes
 pkgs/top-level/all-packages.nix               |   2 -
 12 files changed, 148 insertions(+), 121 deletions(-)
 create mode 100644 pkgs/by-name/pi/pinentry_mac/gettext-0.25.patch
 create mode 100644 pkgs/by-name/pi/pinentry_mac/mac/Main.nib/keyedobjects-101300.nib
 create mode 100644 pkgs/by-name/pi/pinentry_mac/mac/Main.nib/keyedobjects.nib
 create mode 100644 pkgs/by-name/pi/pinentry_mac/mac/Pinentry.nib/keyedobjects-101300.nib
 create mode 100644 pkgs/by-name/pi/pinentry_mac/mac/Pinentry.nib/keyedobjects.nib
 create mode 100644 pkgs/by-name/pi/pinentry_mac/package.nix
 delete mode 100644 pkgs/tools/security/pinentry/mac.nix
 delete mode 100644 pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects-101300.nib
 delete mode 100644 pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects.nib
 delete mode 100644 pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects-101300.nib
 delete mode 100644 pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects.nib

diff --git a/pkgs/by-name/pi/pinentry_mac/gettext-0.25.patch b/pkgs/by-name/pi/pinentry_mac/gettext-0.25.patch
new file mode 100644
index 000000000000..d38289950b2f
--- /dev/null
+++ b/pkgs/by-name/pi/pinentry_mac/gettext-0.25.patch
@@ -0,0 +1,29 @@
+diff --git a/configure.ac b/configure.ac
+index 2a9f5d2..a3d9b79 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -45,6 +45,7 @@ m4_esyscmd([echo ]mym4_version[>VERSION])
+ 
+ AC_INIT([mym4_package],[mym4_version],[https://bugs.gnupg.org])
+ 
++AC_CONFIG_MACRO_DIRS([m4])
+ AC_CONFIG_AUX_DIR([build-aux])
+ AC_CONFIG_HEADERS([config.h])
+ AC_CONFIG_SRCDIR(pinentry/pinentry.h)
+@@ -329,13 +330,15 @@ if test "$pinentry_tty" = "yes"; then
+            [The TTY version of Pinentry is to be build])
+ fi
+ 
++AM_GNU_GETTEXT_VERSION([0.21])
++AM_GNU_GETTEXT([external])
++AM_ICONV
+ 
+ dnl
+ dnl Additional checks pinentry Curses.
+ dnl
+ if test "$pinentry_curses" = "yes" \
+         -o "$fallback_curses" = "yes" ; then
+-  AM_ICONV
+   if test "$am_cv_func_iconv" != "yes"; then
+     AC_MSG_ERROR([[
+ ***
diff --git a/pkgs/by-name/pi/pinentry_mac/mac/Main.nib/keyedobjects-101300.nib b/pkgs/by-name/pi/pinentry_mac/mac/Main.nib/keyedobjects-101300.nib
new file mode 100644
index 0000000000000000000000000000000000000000..18cc1c8b46f5547b00be9780dcea02c243071529
GIT binary patch
literal 974
zcmebCbaE_8&d4lFWn^Gr;9_84kYHe7Fk)a}kYr$BsA6DXuwY<d;A4WwnKLsmG&D3d
zHgz@iG&c7(w)8c&_BXXnY-yU>)IPnrc~)c7?56g)&CLrMn-?~AENbpp+T5|CwPS5-
z=cdNa&5fN~8auZ(wr*?e*xuOd7wn&um6}{q?44R!Jku}OF*!N4xHvN@Gbgj8(m6jb
zFEzO&zo@v!)5$kKr8FniFEKZDmZy_mab<ByYOY&;UP)*{N@7WBSZYymW`16;Uocct
zW`16AuV1iBYH>+sUSdgReqM)PuwGJSNosLF+|sbboYK_d34Xz0nZ=n&IjP~9c`5nj
z#Zy8({W6nW^OEyZQj1)33rZ@zQ!AJH1v_VC=A=01=am%Y=j5aoITxjZ4GvDt0lO09
zHgqreXQmWGZSiz+&PgmT4oXc+ElSNxPVI&YfV543`7fX-zbrE)wW!B07@@V@FW4tB
zDK)3hFW56LCo?ZK1#D!SUvN-<eo3#VlU_bJ5K|IM61)9^!PbCGosJfsAQM61+yyZl
z#O&}34$dzvN>1(c3)aibD=ACNnal-B1<eeMlem}|7#KRZSQr=>TDVvl7#JG3_!t-%
z+PU}{7#OB;2{14)^m7R^FfcT7i7_xROyv@1U|{G5lT)~u85kJaI67cqJ&|=HYbO^Q
z0|Uc!E_Mb6hE^_6I-9`7%fP_U#o5Ef!N9;Ug^QDcfuR?ywTZKjvyG$IFW9l5ASW{!
z9MC;n++bBaU{xRzqN>}mpui<HCpA5>B(;sBBL&I?SqQSK6KoZT2l7uR*jET1LIuQm
zAQ>SB28K>9VK6BICPf(-7-ldq&R}4g!N5F&fd%ZH2AJm<`WyU$J)Iy)*(I?g5iH<b
zT3nK!3lU`KZ14*XE-A{)OK0e9@C)`WElEtuNexad0V{=a9gB(*D;cIX_yzlACi$0^
k<fN8BlXHF%!^8$?f`O+XhK>fmV2B=&@qVSbNvTB)06x4qp#T5?

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/pi/pinentry_mac/mac/Main.nib/keyedobjects.nib b/pkgs/by-name/pi/pinentry_mac/mac/Main.nib/keyedobjects.nib
new file mode 100644
index 0000000000000000000000000000000000000000..90635122ffdc699640a5d0f8dd2efbce27e03564
GIT binary patch
literal 1354
zcmYc)$jK}&F)+Bo$i&RT%ErzUp;DGwRGgWg7pan1l$?=SmRb~|Qj%W~p^~4Jm6}{q
zEX2Urwjf@B-!IrZwK6ru5vu4C2PYSIynvLalU{LUaY<^fTYg?iXhBM1Nop9xz*tWw
zJ%|}8i6w~wj17$I1r&JsR5i5>Oe}2Ny!C^_BVrPhlGC#bipuM_THD$?y8A*^@=9}Z
zZu1KW3JHsdiit}|N=eJe%E>FpD=Djl`2`2%=a<C#1v}^G<)tQ<Waj4;$M^;NXQmW~
zCFYc-7K7dC4{<m|B-Sq&%J)vKERGkD^b2-OPEIW@&P>Y8$t<Zv)+^u_9F|#}nUs?n
zo|%`DUtSz9AdW>jc7vc!$}cJoQ%TNAEG~|MI1Hq^fvJJLL83vdL8L*hfwe)dLAF7@
zLHv@Mgt|twU$8SswO?XxY6EivO9aflm$Y?s^`am~<t65(MnIUU#c_VY&ZWgA`MD5(
zEz;FT=rNQqGLG^KhK76bf(Eur+B&9YF@C|mr6q|;IjO;^C5uhX^+WxFgHuZ`8A@1M
zFSKglXb`?CVQXja;OOM+;u_%>9GqWTl$;vt7wnQ+T#}iW2ny(MzhIxlq|}^v0ad?X
z=Zwsp6zBZBlA`>aoYW%cqExV&;MAPd<dXa%uxErCI2-sH1REGGtGP>fcxuE82zWYy
z{Th^-mRgjWmz>(b+rZVpa>d8jPr}tTFet{;$u~cxG$$3LAFLe04JgVl%S=fviiYY3
zNjESwFf?#C@LbZ?2?+(OMKyX+m_8QKSifM$f`XjPWUzBV4vUP^Xb@=Nhr1#&2yC)I
z15dPLL4iwZPHK8$Noqt2lyOO0CnYsrK*TTDFEh!%v?M3B1Rn8=Q_}R~z!GqwOWHaa
znQ`#YcPuJOtX!Otr62AW3}#<4l*q|n<m3zvD$z^YI$4E_vh*(*N)+cWl9Fm*YG7&*
zy<{j+k-tRB$=Rxb39OC-ELNYtq@l5?xk0i)szJIzra@GINq|{^<&vR9r}csc;Y)@R
zJ^2e7KxXz&i1Q2fbb=%om&B69Mg95=91MaCQVc2#nhZt^<_w+;ehk?Rl?>GkwG0aw
zmND#QIKps=;XcDhhX0JxjCzb7j46!SjAe`!j8%*^jCG6+j7^L!jBSh^j9rX9j1w8>
zGR|jQ$heAeJ>xFM!;F_0uQJ|ae9ZWc@jc^5#&1l_Ozcd&OhQZ|OkzwDOv+3;Ojb-z
zOj%4hOnFQNOhrs3Ow~+%OcR(UF->8b%e0DVFVjh;(@bZX&NE$Py2kX9=?&9=W?p6y
zW-(?7W+`T6W>sc&W=&>oW^-l-W>@AI<^<+^<`U*+=62?O<|)k6nP)Q3W}eHuh<PdV
zD(1D!>zOw)Z)V=Xyq9@D^Fijr%tx7zGoN9;$b6akD)V*bo6NVF?=s(Ke#rcc`8o4T
d=6B5RnLjdrV_{_g113f=#lSETN<%3Y4gkoswr~Id

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/pi/pinentry_mac/mac/Pinentry.nib/keyedobjects-101300.nib b/pkgs/by-name/pi/pinentry_mac/mac/Pinentry.nib/keyedobjects-101300.nib
new file mode 100644
index 0000000000000000000000000000000000000000..5b4fb1a99297501f72d5aa9916b38bc6b7ec5e34
GIT binary patch
literal 30534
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
SNk~_}AasGk4;pXKhy?)n^aFta

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/pi/pinentry_mac/mac/Pinentry.nib/keyedobjects.nib b/pkgs/by-name/pi/pinentry_mac/mac/Pinentry.nib/keyedobjects.nib
new file mode 100644
index 0000000000000000000000000000000000000000..645582fe326d49749522e8bce41d5bbbf1827d97
GIT binary patch
literal 40674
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

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/pi/pinentry_mac/package.nix b/pkgs/by-name/pi/pinentry_mac/package.nix
new file mode 100644
index 000000000000..c7903f703153
--- /dev/null
+++ b/pkgs/by-name/pi/pinentry_mac/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  libassuan,
+  libgpg-error,
+  makeBinaryWrapper,
+  texinfo,
+  common-updater-scripts,
+  writers,
+  re-plistbuddy,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pinentry-mac";
+
+  # NOTE: Don't update manually. Use passthru.updateScript on a Mac with XCode
+  # installed.
+  version = "1.3.1.1";
+
+  src = fetchFromGitHub {
+    owner = "GPGTools";
+    repo = "pinentry";
+    rev = "v${version}";
+    sha256 = "sha256-iVd8Gy8XhQOHCSY7caP2QCgs/MufA+p9RN2pNilrJ9E=";
+  };
+
+  patches = [
+    ./gettext-0.25.patch
+  ];
+
+  # use pregenerated nib files because generating them requires XCode
+  postPatch = ''
+    cp -r ${./mac/Main.nib} macosx/Main.nib
+    cp -r ${./mac/Pinentry.nib} macosx/Pinentry.nib
+    chmod -R u+w macosx/*.nib
+    substituteInPlace macosx/copyInfoPlist.sh \
+      --replace-fail "/usr/libexec/PlistBuddy" "PlistBuddy"
+  '';
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    makeBinaryWrapper
+    texinfo
+    re-plistbuddy
+  ];
+
+  configureFlags = [
+    "--enable-maintainer-mode"
+    "--disable-ncurses"
+    "--with-libgpg-error-prefix=${libgpg-error.dev}"
+    "--with-libassuan-prefix=${libassuan.dev}"
+  ];
+
+  # Silence incompatible pointer types errors building KeychainSupport.m.
+  env.OBJCFLAGS = "-Wno-error=incompatible-pointer-types";
+
+  installPhase = ''
+    mkdir -p $out/Applications $out/bin
+    mv macosx/pinentry-mac.app $out/Applications
+
+    # Compatibility with `lib.getExe`
+    makeWrapper $out/Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac $out/bin/pinentry-mac
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    binaryPath = "Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac";
+    updateScript = writers.writeBash "update-pinentry-mac" ''
+      set -euxo pipefail
+
+      # Avoid using the SDK from Nixpkgs
+      unset DEVELOPER_DIR
+      unset SRCROOT
+
+      main() {
+        macNix=$(nix-instantiate --eval --strict -A "pinentry_mac.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
+        pinentry_macDir=$(dirname "$macNix")
+
+        tag="$(queryLatestTag)"
+        ver="$(expr "$tag" : 'v\(.*\)')"
+
+        ${common-updater-scripts}/bin/update-source-version pinentry_mac "$ver"
+
+        pushd "$pinentry_macDir"
+
+        rm -rf mac
+        mkdir mac
+
+        srcDir="$(nix-build ../../../.. --no-out-link -A pinentry_mac.src)"
+        for path in "$srcDir"/macosx/*.xib; do
+          filename="''${path##*/}"
+          /usr/bin/ibtool --compile "mac/''${filename%.*}.nib" "$path"
+        done
+
+        popd
+      }
+
+      queryLatestTag() {
+        curl -sS https://api.github.com/repos/GPGTools/pinentry/tags \
+          | jq -r '.[] | .name' | sort --version-sort | tail -1
+      }
+
+      main
+    '';
+  };
+
+  meta = {
+    description = "Pinentry for GPG on Mac";
+    license = lib.licenses.gpl2Plus;
+    homepage = "https://github.com/GPGTools/pinentry";
+    maintainers = with lib.maintainers; [ syhner ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "pinentry-mac";
+  };
+}
diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
deleted file mode 100644
index c7903f703153..000000000000
--- a/pkgs/tools/security/pinentry/mac.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  libassuan,
-  libgpg-error,
-  makeBinaryWrapper,
-  texinfo,
-  common-updater-scripts,
-  writers,
-  re-plistbuddy,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pinentry-mac";
-
-  # NOTE: Don't update manually. Use passthru.updateScript on a Mac with XCode
-  # installed.
-  version = "1.3.1.1";
-
-  src = fetchFromGitHub {
-    owner = "GPGTools";
-    repo = "pinentry";
-    rev = "v${version}";
-    sha256 = "sha256-iVd8Gy8XhQOHCSY7caP2QCgs/MufA+p9RN2pNilrJ9E=";
-  };
-
-  patches = [
-    ./gettext-0.25.patch
-  ];
-
-  # use pregenerated nib files because generating them requires XCode
-  postPatch = ''
-    cp -r ${./mac/Main.nib} macosx/Main.nib
-    cp -r ${./mac/Pinentry.nib} macosx/Pinentry.nib
-    chmod -R u+w macosx/*.nib
-    substituteInPlace macosx/copyInfoPlist.sh \
-      --replace-fail "/usr/libexec/PlistBuddy" "PlistBuddy"
-  '';
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook
-    makeBinaryWrapper
-    texinfo
-    re-plistbuddy
-  ];
-
-  configureFlags = [
-    "--enable-maintainer-mode"
-    "--disable-ncurses"
-    "--with-libgpg-error-prefix=${libgpg-error.dev}"
-    "--with-libassuan-prefix=${libassuan.dev}"
-  ];
-
-  # Silence incompatible pointer types errors building KeychainSupport.m.
-  env.OBJCFLAGS = "-Wno-error=incompatible-pointer-types";
-
-  installPhase = ''
-    mkdir -p $out/Applications $out/bin
-    mv macosx/pinentry-mac.app $out/Applications
-
-    # Compatibility with `lib.getExe`
-    makeWrapper $out/Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac $out/bin/pinentry-mac
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    binaryPath = "Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac";
-    updateScript = writers.writeBash "update-pinentry-mac" ''
-      set -euxo pipefail
-
-      # Avoid using the SDK from Nixpkgs
-      unset DEVELOPER_DIR
-      unset SRCROOT
-
-      main() {
-        macNix=$(nix-instantiate --eval --strict -A "pinentry_mac.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
-        pinentry_macDir=$(dirname "$macNix")
-
-        tag="$(queryLatestTag)"
-        ver="$(expr "$tag" : 'v\(.*\)')"
-
-        ${common-updater-scripts}/bin/update-source-version pinentry_mac "$ver"
-
-        pushd "$pinentry_macDir"
-
-        rm -rf mac
-        mkdir mac
-
-        srcDir="$(nix-build ../../../.. --no-out-link -A pinentry_mac.src)"
-        for path in "$srcDir"/macosx/*.xib; do
-          filename="''${path##*/}"
-          /usr/bin/ibtool --compile "mac/''${filename%.*}.nib" "$path"
-        done
-
-        popd
-      }
-
-      queryLatestTag() {
-        curl -sS https://api.github.com/repos/GPGTools/pinentry/tags \
-          | jq -r '.[] | .name' | sort --version-sort | tail -1
-      }
-
-      main
-    '';
-  };
-
-  meta = {
-    description = "Pinentry for GPG on Mac";
-    license = lib.licenses.gpl2Plus;
-    homepage = "https://github.com/GPGTools/pinentry";
-    maintainers = with lib.maintainers; [ syhner ];
-    platforms = lib.platforms.darwin;
-    mainProgram = "pinentry-mac";
-  };
-}
diff --git a/pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects-101300.nib b/pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects-101300.nib
deleted file mode 100644
index 18cc1c8b46f5547b00be9780dcea02c243071529..0000000000000000000000000000000000000000
GIT binary patch
literal 0
HcmV?d00001

literal 974
zcmebCbaE_8&d4lFWn^Gr;9_84kYHe7Fk)a}kYr$BsA6DXuwY<d;A4WwnKLsmG&D3d
zHgz@iG&c7(w)8c&_BXXnY-yU>)IPnrc~)c7?56g)&CLrMn-?~AENbpp+T5|CwPS5-
z=cdNa&5fN~8auZ(wr*?e*xuOd7wn&um6}{q?44R!Jku}OF*!N4xHvN@Gbgj8(m6jb
zFEzO&zo@v!)5$kKr8FniFEKZDmZy_mab<ByYOY&;UP)*{N@7WBSZYymW`16;Uocct
zW`16AuV1iBYH>+sUSdgReqM)PuwGJSNosLF+|sbboYK_d34Xz0nZ=n&IjP~9c`5nj
z#Zy8({W6nW^OEyZQj1)33rZ@zQ!AJH1v_VC=A=01=am%Y=j5aoITxjZ4GvDt0lO09
zHgqreXQmWGZSiz+&PgmT4oXc+ElSNxPVI&YfV543`7fX-zbrE)wW!B07@@V@FW4tB
zDK)3hFW56LCo?ZK1#D!SUvN-<eo3#VlU_bJ5K|IM61)9^!PbCGosJfsAQM61+yyZl
z#O&}34$dzvN>1(c3)aibD=ACNnal-B1<eeMlem}|7#KRZSQr=>TDVvl7#JG3_!t-%
z+PU}{7#OB;2{14)^m7R^FfcT7i7_xROyv@1U|{G5lT)~u85kJaI67cqJ&|=HYbO^Q
z0|Uc!E_Mb6hE^_6I-9`7%fP_U#o5Ef!N9;Ug^QDcfuR?ywTZKjvyG$IFW9l5ASW{!
z9MC;n++bBaU{xRzqN>}mpui<HCpA5>B(;sBBL&I?SqQSK6KoZT2l7uR*jET1LIuQm
zAQ>SB28K>9VK6BICPf(-7-ldq&R}4g!N5F&fd%ZH2AJm<`WyU$J)Iy)*(I?g5iH<b
zT3nK!3lU`KZ14*XE-A{)OK0e9@C)`WElEtuNexad0V{=a9gB(*D;cIX_yzlACi$0^
k<fN8BlXHF%!^8$?f`O+XhK>fmV2B=&@qVSbNvTB)06x4qp#T5?

diff --git a/pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects.nib b/pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects.nib
deleted file mode 100644
index 90635122ffdc699640a5d0f8dd2efbce27e03564..0000000000000000000000000000000000000000
GIT binary patch
literal 0
HcmV?d00001

literal 1354
zcmYc)$jK}&F)+Bo$i&RT%ErzUp;DGwRGgWg7pan1l$?=SmRb~|Qj%W~p^~4Jm6}{q
zEX2Urwjf@B-!IrZwK6ru5vu4C2PYSIynvLalU{LUaY<^fTYg?iXhBM1Nop9xz*tWw
zJ%|}8i6w~wj17$I1r&JsR5i5>Oe}2Ny!C^_BVrPhlGC#bipuM_THD$?y8A*^@=9}Z
zZu1KW3JHsdiit}|N=eJe%E>FpD=Djl`2`2%=a<C#1v}^G<)tQ<Waj4;$M^;NXQmW~
zCFYc-7K7dC4{<m|B-Sq&%J)vKERGkD^b2-OPEIW@&P>Y8$t<Zv)+^u_9F|#}nUs?n
zo|%`DUtSz9AdW>jc7vc!$}cJoQ%TNAEG~|MI1Hq^fvJJLL83vdL8L*hfwe)dLAF7@
zLHv@Mgt|twU$8SswO?XxY6EivO9aflm$Y?s^`am~<t65(MnIUU#c_VY&ZWgA`MD5(
zEz;FT=rNQqGLG^KhK76bf(Eur+B&9YF@C|mr6q|;IjO;^C5uhX^+WxFgHuZ`8A@1M
zFSKglXb`?CVQXja;OOM+;u_%>9GqWTl$;vt7wnQ+T#}iW2ny(MzhIxlq|}^v0ad?X
z=Zwsp6zBZBlA`>aoYW%cqExV&;MAPd<dXa%uxErCI2-sH1REGGtGP>fcxuE82zWYy
z{Th^-mRgjWmz>(b+rZVpa>d8jPr}tTFet{;$u~cxG$$3LAFLe04JgVl%S=fviiYY3
zNjESwFf?#C@LbZ?2?+(OMKyX+m_8QKSifM$f`XjPWUzBV4vUP^Xb@=Nhr1#&2yC)I
z15dPLL4iwZPHK8$Noqt2lyOO0CnYsrK*TTDFEh!%v?M3B1Rn8=Q_}R~z!GqwOWHaa
znQ`#YcPuJOtX!Otr62AW3}#<4l*q|n<m3zvD$z^YI$4E_vh*(*N)+cWl9Fm*YG7&*
zy<{j+k-tRB$=Rxb39OC-ELNYtq@l5?xk0i)szJIzra@GINq|{^<&vR9r}csc;Y)@R
zJ^2e7KxXz&i1Q2fbb=%om&B69Mg95=91MaCQVc2#nhZt^<_w+;ehk?Rl?>GkwG0aw
zmND#QIKps=;XcDhhX0JxjCzb7j46!SjAe`!j8%*^jCG6+j7^L!jBSh^j9rX9j1w8>
zGR|jQ$heAeJ>xFM!;F_0uQJ|ae9ZWc@jc^5#&1l_Ozcd&OhQZ|OkzwDOv+3;Ojb-z
zOj%4hOnFQNOhrs3Ow~+%OcR(UF->8b%e0DVFVjh;(@bZX&NE$Py2kX9=?&9=W?p6y
zW-(?7W+`T6W>sc&W=&>oW^-l-W>@AI<^<+^<`U*+=62?O<|)k6nP)Q3W}eHuh<PdV
zD(1D!>zOw)Z)V=Xyq9@D^Fijr%tx7zGoN9;$b6akD)V*bo6NVF?=s(Ke#rcc`8o4T
d=6B5RnLjdrV_{_g113f=#lSETN<%3Y4gkoswr~Id

diff --git a/pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects-101300.nib b/pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects-101300.nib
deleted file mode 100644
index 5b4fb1a99297501f72d5aa9916b38bc6b7ec5e34..0000000000000000000000000000000000000000
GIT binary patch
literal 0
HcmV?d00001

literal 30534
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
SNk~_}AasGk4;pXKhy?)n^aFta

diff --git a/pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects.nib b/pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects.nib
deleted file mode 100644
index 645582fe326d49749522e8bce41d5bbbf1827d97..0000000000000000000000000000000000000000
GIT binary patch
literal 0
HcmV?d00001

literal 40674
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

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fac40eb76e03..ad5a87bc9a96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2364,8 +2364,6 @@ with pkgs;
     pinentry-all
     ;
 
-  pinentry_mac = callPackage ../tools/security/pinentry/mac.nix { };
-
   plan9port = callPackage ../tools/system/plan9port {
     inherit (darwin) DarwinTools;
   };
