From: "Kovacsics Robert (NixOS)" <kovirobi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacspeak: init at 44
Date: Mon, 02 Apr 2018 16:35:55 +0000
Message-ID: <38343.patch.e3e198898cf0@nixpkgs.nixlore.dev>
In-Reply-To: <38343@nixpkgs.nixlore.dev>
References: <38343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38343/commits/e3e198898cf0895bf19f916d4c7725d701c190b2
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/emacspeak/default.nix | 87 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs-modes/emacspeak/default.nix

diff --git a/pkgs/applications/editors/emacs-modes/emacspeak/default.nix b/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
new file mode 100644
index 000000000000..53ed2d2eb09d
--- /dev/null
+++ b/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
@@ -0,0 +1,87 @@
+{ stdenv, fetchurl, makeWrapper, emacs, texinfo, tcl, tk, tclx
+, espeakTTS ? true, espeak ? null
+, outLoudTTS ? false, glibc_multi ? null, alsaLib ? null
+, decTalkTTS ? false}:
+
+assert espeakTTS -> espeak != null;
+
+assert outLoudTTS -> glibc_multi != null;
+assert outLoudTTS -> alsaLib != null;
+assert outLoudTTS -> false; # Could not get it to work
+
+assert decTalkTTS -> false; # Could not get it to work
+
+stdenv.mkDerivation rec {
+  name = "emacspeak-${version}";
+  version = "44.0";
+
+  src = fetchurl {
+    url = "https://github.com/tvraman/emacspeak/releases/download/44.0/${name}.tar.bz2";
+    sha256 = "1mbgfcd2hk8xya85cx7zwd4k5zn2lqqqqmqpc35860ljsm58zspq";
+  };
+
+  tclLibraries = [ tclx tk ];
+  tclLibPaths = stdenv.lib.concatStringsSep " "
+    (map (p: "${p}/lib/${p.libPrefix}") tclLibraries);
+
+  buildInputs = [ makeWrapper emacs texinfo
+                  espeak glibc_multi alsaLib
+                  tcl ] ++ tclLibraries;
+
+  configurePhase = ''
+    make config
+
+    ${if espeakTTS then "" else
+      "sed '/INSTALL.*ESPEAK/d' -i Makefile"}
+    ${if outLoudTTS then "" else
+      "sed '/INSTALL.*OUTLOUD/d' -i Makefile"}
+    ${if decTalkTTS then "" else
+      "sed '/INSTALL.*DTKTTS/d' -i Makefile"}
+  '';
+
+  buildPhase = ''
+    make
+
+    ${if espeakTTS then
+      "(cd servers/linux-espeak;
+        make)"
+    else ""}
+    ${if outLoudTTS then
+      "(cd servers/linux-outloud;
+        make)"
+    else ""}
+    ${if decTalkTTS then
+      "(cd servers/software-dtk;
+        make)"
+    else ""}
+  '';
+
+  installPhase = ''
+    make prefix=$out SRC=$out/share/emacs/site-lisp/emacspeak install
+
+    ${if espeakTTS then
+      "(cd servers/linux-espeak;
+        make PREFIX=$out install)"
+    else ""}
+    ${if outLoudTTS then
+      "(cd servers/linux-outloud;
+        make PREFIX=$out install)"
+    else ""}
+    ${if decTalkTTS then
+      "(cd servers/software-dtk;
+        make PREFIX=$out install)"
+    else ""}
+
+    for prog in `grep -rl '^#!/usr/bin/tclsh' $out`; do
+      wrapProgram "$prog" --set TCLLIBPATH '"${tclLibPaths}"'
+    done
+  '';
+
+  meta = {
+    description = "Speech mode for Emacs";
+    homepage = http://emacspeak.sourceforge.net;
+    license     = stdenv.lib.licenses.gpl2Plus;
+    platforms   = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ kovirobi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe301ed0974e..07e35a05180d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15311,6 +15311,8 @@ with pkgs;
 
     emacsSessionManagement = callPackage ../applications/editors/emacs-modes/session-management-for-emacs { };
 
+    emacspeak = callPackage ../applications/editors/emacs-modes/emacspeak { };
+
     emacsw3m = callPackage ../applications/editors/emacs-modes/emacs-w3m { };
 
     emms = callPackage ../applications/editors/emacs-modes/emms { };
