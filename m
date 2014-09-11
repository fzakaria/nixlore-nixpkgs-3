From: "lostdj" <lostdj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added SmartGitHg.
Date: Thu, 11 Sep 2014 17:53:19 +0000
Message-ID: <4037.patch.0feb35cec9ea@nixpkgs.nixlore.dev>
In-Reply-To: <4037@nixpkgs.nixlore.dev>
References: <4037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4037/commits/0feb35cec9ea9a00f88562c43f7e6908379e333c
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/smartgithg/default.nix | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/version-management/smartgithg/default.nix

diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
new file mode 100644
index 000000000000..a91966d258a1
--- /dev/null
+++ b/pkgs/applications/version-management/smartgithg/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, fetchurl, makeWrapper, jre, which, git, xlibs, glib, gtk2
+}:
+
+assert stdenv.isLinux;
+
+let version = "6_0_6";
+
+in
+
+stdenv.mkDerivation rec {
+  name = "smartgithg-${version}";
+
+  src = fetchurl {
+    url = "http://www.syntevo.com/download/smartgithg/smartgithg-generic-${version}.tar.gz";
+    sha256 = "1ri6hh6hi09ks1yivm84w3p191lysba5dgz0zfaq7wcf2dh1br0k";
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  buildCommand =
+  ''
+    tar xvzf $src
+    mkdir -p $out
+    sgh=smartgithg-${version}
+    cp -a $sgh $out
+
+    mkdir -p $out/bin
+
+    jre=${jre}/lib/openjdk
+
+    makeWrapper $out/$sgh/bin/smartgithg.sh $out/bin/smartgit \
+      --prefix PATH : ${jre}/bin:${which}/bin:${gtk2}/lib:${git}/bin \
+      --prefix LD_LIBRARY_PATH : ${xlibs.libXtst}/lib:${glib}/lib:${gtk2}/lib \
+      --prefix JRE_HOME : $jre \
+      --prefix JAVA_HOME : $jre
+
+      patchShebangs $out
+  '';
+
+  meta = {
+    description = "Graphical Git client";
+    homepage = http://www.syntevo.com/smartgit/;
+    longDescription =
+    ''
+      SmartGit is a Git client with support for GitHub Pull Requests+Comments, SVN and Mercurial.
+    '';
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.unfree;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9bdf2462406e..273900f17c82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9382,6 +9382,8 @@ let
 
   shotcut = callPackage ../applications/video/shotcut { mlt = mlt-qt5; };
 
+  smartgithg = callPackage ../applications/version-management/smartgithg { };
+
   smplayer = callPackage ../applications/video/smplayer { };
 
   sup = with rubyLibs; callPackage ../applications/networking/mailreaders/sup {
