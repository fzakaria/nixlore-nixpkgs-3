From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Lift fix-points out from within `pkgFun` to `pkgFun`'s callsites
Date: Wed, 18 Nov 2015 03:40:03 +0000
Message-ID: <11110.patch.52c13a68c3f3@nixpkgs.nixlore.dev>
In-Reply-To: <11110@nixpkgs.nixlore.dev>
References: <11110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11110/commits/52c13a68c3f32f6ffc010eb00301740bafebad5c
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 115 ++++++++++++++++----------------
 1 file changed, 57 insertions(+), 58 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ffc1375fc057..ab8d59beb711 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -115,17 +115,67 @@ let
       overrides = mkOverrides pkgsOrig (overrider pkgsOrig);
 
       # The un-overriden packages, passed to `overrider'.
-      pkgsOrig = pkgsFun pkgs {};
+      pkgsOrig = pkgsFun pkgs pkgsOrig;
 
       # The overriden, final packages.
-      pkgs = pkgsFun pkgs overrides;
+      pkgs = pkgsFun pkgs pkgs // overrides;
     in pkgs;
 
 
   # The package compositions.  Yes, this isn't properly indented.
-  pkgsFun = pkgs: overrides:
-    let defaultScope = pkgs // pkgs.xorg; self = self_ // overrides;
-    self_ = with self; helperFunctions // {
+  pkgsFun = pkgs: self: let
+    defaultScope = pkgs // pkgs.xorg;
+
+    rawAliases = with self; rec {
+      adobeReader = adobe-reader;
+      arduino_core = arduino-core; # added 2015-02-04
+      asciidocFull = asciidoc-full; # added 2014-06-22
+      bridge_utils = bridge-utils; # added 2015-02-20
+      buildbotSlave = buildbot-slave; # added 2014-12-09
+      cheetahTemplate = pythonPackages.cheetah; # 2015-06-15
+      clangAnalyzer = clang-analyzer; # added 2015-02-20
+      cool-old-term = cool-retro-term; # added 2015-01-31
+      cv = progress; # added 2015-09-06
+      enblendenfuse = enblend-enfuse;	# 2015-09-30
+      exfat-utils = exfat; # 2015-09-11
+      firefoxWrapper = firefox-wrapper;
+      fuse_exfat = exfat; # 2015-09-11
+      haskell-ng = haskell; # 2015-04-19
+      haskellngPackages = haskellPackages; # 2015-04-19
+      htmlTidy = html-tidy; # added 2014-12-06
+      inherit (haskell.compiler) jhc uhc; # 2015-05-15
+      inotifyTools = inotify-tools;
+      jquery_ui = jquery-ui; # added 2014-09-07
+      libtidy = html-tidy; # added 2014-12-21
+      lttngTools = lttng-tools; # added 2014-07-31
+      lttngUst = lttng-ust; # added 2014-07-31
+      nfsUtils = nfs-utils; # added 2014-12-06
+      quassel_qt5 = kf5Packages.quassel_qt5; # added 2015-09-30
+      quasselClient_qt5 = kf5Packages.quasselClient_qt5; # added 2015-09-30
+      quasselDaemon_qt5 = kf5Packages.quasselDaemon; # added 2015-09-30
+      quassel_kf5 = kf5Packages.quassel; # added 2015-09-30
+      quasselClient_kf5 = kf5Packages.quasselClient; # added 2015-09-30
+      rdiff_backup = rdiff-backup; # added 2014-11-23
+      rssglx = rss-glx; #added 2015-03-25
+      rxvt_unicode_with-plugins = rxvt_unicode-with-plugins; # added 2015-04-02
+      speedtest_cli = speedtest-cli; # added 2015-02-17
+      sqliteInteractive = sqlite-interactive; # added 2014-12-06
+      x11 = xlibsWrapper; # added 2015-09
+      xf86_video_nouveau = xorg.xf86videonouveau; # added 2015-09
+      xlibs = xorg; # added 2015-09
+      youtube-dl = pythonPackages.youtube-dl; # added 2015-06-07
+      youtubeDL = youtube-dl; # added 2014-10-26
+      pidginlatexSF = pidginlatex; # added 2014-11-02
+    };
+
+    tweakAlias = _n: alias: with lib;
+      if alias.recurseForDerivations or false
+      then removeAttrs alias ["recurseForDerivations"]
+      else alias;
+
+    aliases = lib.mapAttrs tweakAlias rawAliases;
+
+  in with self; helperFunctions // aliases // {
 
   # Make some arguments passed to all-packages.nix available
   inherit system platform;
@@ -157,7 +207,7 @@ let
   # will use the new version.
   overridePackages = f:
     let
-      newpkgs = pkgsFun newpkgs overrides;
+      newpkgs = pkgsFun newpkgs newpkgs // overrides;
       overrides = mkOverrides pkgs (f newpkgs pkgs);
     in newpkgs;
 
@@ -15349,56 +15399,5 @@ let
 
   mg = callPackage ../applications/editors/mg { };
 
-}; # self_ =
-
-
-  ### Deprecated aliases - for backward compatibility
-
-aliases = with self; rec {
-  adobeReader = adobe-reader;
-  arduino_core = arduino-core;  # added 2015-02-04
-  asciidocFull = asciidoc-full;  # added 2014-06-22
-  bridge_utils = bridge-utils;  # added 2015-02-20
-  buildbotSlave = buildbot-slave;  # added 2014-12-09
-  cheetahTemplate = pythonPackages.cheetah; # 2015-06-15
-  clangAnalyzer = clang-analyzer;  # added 2015-02-20
-  cool-old-term = cool-retro-term; # added 2015-01-31
-  cv = progress; # added 2015-09-06
-  enblendenfuse = enblend-enfuse;	# 2015-09-30
-  exfat-utils = exfat;                  # 2015-09-11
-  firefoxWrapper = firefox-wrapper;
-  fuse_exfat = exfat;                   # 2015-09-11
-  haskell-ng = haskell;                 # 2015-04-19
-  haskellngPackages = haskellPackages;  # 2015-04-19
-  htmlTidy = html-tidy;  # added 2014-12-06
-  inherit (haskell.compiler) jhc uhc;   # 2015-05-15
-  inotifyTools = inotify-tools;
-  jquery_ui = jquery-ui;  # added 2014-09-07
-  libtidy = html-tidy;  # added 2014-12-21
-  lttngTools = lttng-tools;  # added 2014-07-31
-  lttngUst = lttng-ust;  # added 2014-07-31
-  nfsUtils = nfs-utils;  # added 2014-12-06
-  quassel_qt5 = kf5Packages.quassel_qt5; # added 2015-09-30
-  quasselClient_qt5 = kf5Packages.quasselClient_qt5; # added 2015-09-30
-  quasselDaemon_qt5 = kf5Packages.quasselDaemon; # added 2015-09-30
-  quassel_kf5 = kf5Packages.quassel; # added 2015-09-30
-  quasselClient_kf5 = kf5Packages.quasselClient; # added 2015-09-30
-  rdiff_backup = rdiff-backup;  # added 2014-11-23
-  rssglx = rss-glx; #added 2015-03-25
-  rxvt_unicode_with-plugins = rxvt_unicode-with-plugins; # added 2015-04-02
-  speedtest_cli = speedtest-cli;  # added 2015-02-17
-  sqliteInteractive = sqlite-interactive;  # added 2014-12-06
-  x11 = xlibsWrapper; # added 2015-09
-  xf86_video_nouveau = xorg.xf86videonouveau; # added 2015-09
-  xlibs = xorg; # added 2015-09
-  youtube-dl = pythonPackages.youtube-dl; # added 2015-06-07
-  youtubeDL = youtube-dl;  # added 2014-10-26
-  pidginlatexSF = pidginlatex; # added 2014-11-02
 };
-
-tweakAlias = _n: alias: with lib;
-  if alias.recurseForDerivations or false then
-    removeAttrs alias ["recurseForDerivations"]
-  else alias;
-
-in lib.mapAttrs tweakAlias aliases // self; in pkgs
+in pkgs
