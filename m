From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Create top-level fonts namespace
Date: Sat, 24 Sep 2016 18:14:22 +0000
Message-ID: <18928.patch.3ed7992f6aef@nixpkgs.nixlore.dev>
In-Reply-To: <18928@nixpkgs.nixlore.dev>
References: <18928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18928/commits/3ed7992f6aefaa1af3240a82dd2da71859a6148d
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1703.xml    |   3 +
 nixos/modules/config/fonts/corefonts.nix      |   4 +-
 nixos/modules/config/fonts/fonts.nix          |  10 +-
 .../x11/desktop-managers/enlightenment.nix    |   2 +-
 .../services/x11/desktop-managers/gnome3.nix  |   2 +-
 .../services/x11/desktop-managers/kde5.nix    |   2 +-
 pkgs/top-level/aliases.nix                    |  31 +-
 pkgs/top-level/all-packages.nix               | 311 +++---------------
 pkgs/top-level/fonts.nix                      | 268 +++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 10 files changed, 354 insertions(+), 281 deletions(-)
 create mode 100644 pkgs/top-level/fonts.nix

diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
index 2eda8a56b202..83e445acbcec 100644
--- a/nixos/doc/manual/release-notes/rl-1703.xml
+++ b/nixos/doc/manual/release-notes/rl-1703.xml
@@ -34,6 +34,9 @@ following incompatible changes:</para>
       <literal>gtk</literal>, <literal>gtkmm</literal> and several others.
       Now you need to use versioned attributes, like <literal>gnome3</literal>.
     </para>
+    <para>
+      All font packages have been moved into <literal>nixpkgs.fonts</literal>.
+    </para>
   </listitem>
 </itemizedlist>
 
diff --git a/nixos/modules/config/fonts/corefonts.nix b/nixos/modules/config/fonts/corefonts.nix
index b9f69879a103..d68a52dbb755 100644
--- a/nixos/modules/config/fonts/corefonts.nix
+++ b/nixos/modules/config/fonts/corefonts.nix
@@ -1,5 +1,5 @@
 # This module is deprecated, since you can just say ‘fonts.fonts = [
-# pkgs.corefonts ];’ instead.
+# pkgs.fonts.corefonts ];’ instead.
 
 { config, lib, pkgs, ... }:
 
@@ -29,7 +29,7 @@ with lib;
 
   config = mkIf config.fonts.enableCoreFonts {
 
-    fonts.fonts = [ pkgs.corefonts ];
+    fonts.fonts = [ pkgs.fonts.corefonts ];
 
   };
 
diff --git a/nixos/modules/config/fonts/fonts.nix b/nixos/modules/config/fonts/fonts.nix
index af3d93fc1bc4..8677d3d74669 100644
--- a/nixos/modules/config/fonts/fonts.nix
+++ b/nixos/modules/config/fonts/fonts.nix
@@ -12,7 +12,7 @@ with lib;
       fonts = mkOption {
         type = types.listOf types.path;
         default = [];
-        example = literalExample "[ pkgs.dejavu_fonts ]";
+        example = literalExample "[ pkgs.fonts.dejavu_fonts ]";
         description = "List of primary font paths.";
       };
 
@@ -35,13 +35,13 @@ with lib;
       [
         pkgs.xorg.fontbhlucidatypewriter100dpi
         pkgs.xorg.fontbhlucidatypewriter75dpi
-        pkgs.dejavu_fonts
-        pkgs.freefont_ttf
-        pkgs.liberation_ttf
+        pkgs.fonts.dejavu_fonts
+        pkgs.fonts.freefont_ttf
+        pkgs.fonts.liberation_ttf
         pkgs.xorg.fontbh100dpi
         pkgs.xorg.fontmiscmisc
         pkgs.xorg.fontcursormisc
-        pkgs.unifont
+        pkgs.fonts.unifont
       ];
 
   };
diff --git a/nixos/modules/services/x11/desktop-managers/enlightenment.nix b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
index 7ea8b30d23d1..84d040d9c254 100644
--- a/nixos/modules/services/x11/desktop-managers/enlightenment.nix
+++ b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
@@ -69,7 +69,7 @@ in
         target = "X11/xkb";
       };
 
-    fonts.fonts = [ pkgs.dejavu_fonts pkgs.ubuntu_font_family ];
+    fonts.fonts = with pkgs.fonts; [ dejavu_fonts ubuntu_font_family ];
 
     services.udisks2.enable = true;
     services.upower.enable = config.powerManagement.enable;
diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index b3da25448029..f6eb8b68a286 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -125,7 +125,7 @@ in {
     hardware.bluetooth.enable = mkDefault true;
     services.xserver.libinput.enable = mkDefault true; # for controlling touchpad settings via gnome control center
 
-    fonts.fonts = [ pkgs.dejavu_fonts pkgs.cantarell_fonts ];
+    fonts.fonts = with pkgs.fonts; [ dejavu_fonts cantarell_fonts ];
 
     services.xserver.desktopManager.session = singleton
       { name = "gnome3";
diff --git a/nixos/modules/services/x11/desktop-managers/kde5.nix b/nixos/modules/services/x11/desktop-managers/kde5.nix
index bc010d1ce1cf..f89e47244be3 100644
--- a/nixos/modules/services/x11/desktop-managers/kde5.nix
+++ b/nixos/modules/services/x11/desktop-managers/kde5.nix
@@ -197,7 +197,7 @@ in
           then { GDK_PIXBUF_MODULE_FILE = "${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"; }
           else { });
 
-    fonts.fonts = [ (kde5.oxygen-fonts or pkgs.noto-fonts) ];
+    fonts.fonts = [ (kde5.oxygen-fonts or pkgs.fonts.noto-fonts) ];
 
     programs.ssh.askPassword = "${kde5.ksshaskpass.out}/bin/ksshaskpass";
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0c93a212f802..7a8b2845f092 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -103,7 +103,7 @@ doNotDisplayTwice rec {
   system_config_printer = system-config-printer;  # added 2016-01-03
   telepathy_qt5 = qt5.telepathy;  # added 2015-12-19
   tftp_hpa = tftp-hpa; # added 2015-04-03
-  ucsFonts = ucs-fonts; # added 2016-07-15
+  ucsFonts = fonts.ucs-fonts; # added 2016-07-15
   usb_modeswitch = usb-modeswitch; # added 2016-05-10
   vimbWrapper = vimb; # added 2015-01
   vimprobable2Wrapper = vimprobable2; # added 2015-01
@@ -114,4 +114,33 @@ doNotDisplayTwice rec {
   xlibs = xorg; # added 2015-09
   youtubeDL = youtube-dl;  # added 2014-10-26
   m3d-linux = m33-linux; # added 2016-08-13
+
+  # added 2016-09-24
+  inherit (fonts) andagii anonymousPro arkpandora_ttf aurulent-sans
+    baekmuk-ttf bakoma_ttf cabin caladea cantarell_fonts carlito comfortaa
+    comic-neue comic-relief corefonts culmus clearlyU cm_unicode crimson
+    dejavu_fonts dejavu_fontsEnv dina-font dina-font-pcf dosis dosemu_fonts
+    eb-garamond emojione encode-sans fantasque-sans-mono fira fira-code
+    fira-mono font-awesome-ttf freefont_ttf font-droid gentium
+    gentium-book-basic gohufont google-fonts gyre-fonts hack-font hasklig
+    helvetica-neue-lt-std hanazono inconsolata inconsolata-lgc iosevka
+    ipafont ipaexfont junicode kawkab-mono-font kochi-substitute
+    kochi-substitute-naga10 lato league-of-moveable-type
+    liberation_ttf_from_source liberation_ttf_binary liberation_ttf
+    liberationsansnarrow liberationsansnarrow_binary libertine
+    libre-baskerville libre-bodoni libre-caslon libre-franklin lmmath lmodern
+    lobster-two lohit-fonts marathi-cursive meslo-lg mononoki montserrat
+    mph_2b_damase mplus-outline-fonts mro-unicode nafees nerdfonts
+    norwester-font noto-fonts noto-fonts-cjk noto-fonts-emoji oldstandard
+    oldsindhi open-dyslexic opensans-ttf orbitron oxygenfonts pecita
+    paratype-pt-mono paratype-pt-sans paratype-pt-serif poly powerline-fonts
+    profont proggyfonts sampradaya signwriting soundfont-fluid stix-otf
+    symbola aegyptus akkadian anatolian maya unidings musica analecta
+    quattrocento quattrocento-sans roboto roboto-mono roboto-slab
+    source-code-pro source-sans-pro source-serif-pro sourceHanSansPackages
+    source-han-sans-japanese source-han-sans-korean
+    source-han-sans-simplified-chinese source-han-sans-traditional-chinese
+    tai-ahom tewi-font theano tempora_lgc terminus_font tipa ttf_bitstream_vera
+    ubuntu_font_family ucs-fonts uni-vga unifont unifont_upper vistafonts
+    wqy_microhei wqy_zenhei xits-math;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24a55fe6ce80..fbc9732f674f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1854,8 +1854,6 @@ in
 
   google-cloud-sdk = callPackage ../tools/admin/google-cloud-sdk { };
 
-  google-fonts = callPackage ../data/fonts/google-fonts { };
-
   gource = callPackage ../applications/version-management/gource { };
 
   gpart = callPackage ../tools/filesystems/gpart { };
@@ -2740,8 +2738,6 @@ in
 
   ndjbdns = callPackage ../tools/networking/ndjbdns { };
 
-  nerdfonts = callPackage ../data/fonts/nerdfonts { };
-
   nestopia = callPackage ../misc/emulators/nestopia { };
 
   netatalk = callPackage ../tools/filesystems/netatalk { };
@@ -3236,7 +3232,9 @@ in
 
   profile-sync-daemon = callPackage ../tools/misc/profile-sync-daemon { };
 
-  projectm = callPackage ../applications/audio/projectm { };
+  projectm = callPackage ../applications/audio/projectm {
+    inherit (fonts) ttf_bitstream_vera;
+  };
 
   proot = callPackage ../tools/system/proot { };
 
@@ -4854,6 +4852,7 @@ in
       callPackage ../development/compilers/openjdk-darwin/8.nix { }
     else
       callPackage ../development/compilers/openjdk/8.nix {
+        inherit (fonts) liberation_ttf;
         bootjdk = callPackage ../development/compilers/openjdk/bootstrap.nix { version = "8"; };
       };
 
@@ -6165,7 +6164,9 @@ in
 
   pyrex096 = callPackage ../development/interpreters/pyrex/0.9.6.nix { };
 
-  racket = callPackage ../development/interpreters/racket { };
+  racket = callPackage ../development/interpreters/racket {
+    inherit (fonts) freefont_ttf;
+  };
 
   rakudo = callPackage ../development/interpreters/rakudo {
     inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
@@ -7497,7 +7498,9 @@ in
 
   fontconfig_210 = callPackage ../development/libraries/fontconfig/2.10.nix { };
 
-  fontconfig = callPackage ../development/libraries/fontconfig { };
+  fontconfig = callPackage ../development/libraries/fontconfig {
+    inherit (fonts) dejavu_fonts;
+  };
 
   fontconfig-ultimate = callPackage ../development/libraries/fontconfig-ultimate {};
 
@@ -7506,6 +7509,7 @@ in
   makeFontsConf = let fontconfig_ = fontconfig; in {fontconfig ? fontconfig_, fontDirectories}:
     callPackage ../development/libraries/fontconfig/make-fonts-conf.nix {
       inherit fontconfig fontDirectories;
+      inherit (fonts) dejavu_fonts;
     };
 
   makeFontsCache = let fontconfig_ = fontconfig; in {fontconfig ? fontconfig_, fontDirectories}:
@@ -9493,6 +9497,7 @@ in
     telepathy = callPackage ../development/libraries/telepathy/qt { };
 
     vlc = lowPrio (callPackage ../applications/video/vlc {
+      inherit (fonts) freefont_ttf;
       qt4 = null;
       withQt5 = true;
       ffmpeg = ffmpeg_2;
@@ -10983,7 +10988,9 @@ in
 
   xqilla = callPackage ../development/tools/xqilla { };
 
-  xquartz = callPackage ../servers/x11/xquartz { };
+  xquartz = callPackage ../servers/x11/xquartz {
+    inherit (fonts) ttf_bitstream_vera freefont_ttf liberation_ttf_binary;
+  };
   quartz-wm = callPackage ../servers/x11/quartz-wm {
     stdenv = clangStdenv;
     inherit (darwin.apple_sdk.frameworks) AppKit;
@@ -12127,64 +12134,18 @@ in
 
   ### DATA
 
-  andagii = callPackage ../data/fonts/andagii { };
+  fonts = recurseIntoAttrs (callPackage ./fonts.nix {});
 
   android-udev-rules = callPackage ../os-specific/linux/android-udev-rules { };
 
-  anonymousPro = callPackage ../data/fonts/anonymous-pro { };
-
   arc-icon-theme = callPackage ../data/icons/arc-icon-theme { };
 
-  arkpandora_ttf = callPackage ../data/fonts/arkpandora { };
-
-  aurulent-sans = callPackage ../data/fonts/aurulent-sans { };
-
-  baekmuk-ttf = callPackage ../data/fonts/baekmuk-ttf { };
-
-  bakoma_ttf = callPackage ../data/fonts/bakoma-ttf { };
-
   bgnet = callPackage ../data/documentation/bgnet { };
 
   cacert = callPackage ../data/misc/cacert { };
 
-  caladea = callPackage ../data/fonts/caladea {};
-
-  cantarell_fonts = callPackage ../data/fonts/cantarell-fonts { };
-
-  carlito = callPackage ../data/fonts/carlito {};
-
-  comfortaa = callPackage ../data/fonts/comfortaa {};
-
-  comic-neue = callPackage ../data/fonts/comic-neue { };
-
-  comic-relief = callPackage ../data/fonts/comic-relief {};
-
   coreclr = callPackage ../development/compilers/coreclr { };
 
-  corefonts = callPackage ../data/fonts/corefonts { };
-
-  culmus = callPackage ../data/fonts/culmus { };
-
-  clearlyU = callPackage ../data/fonts/clearlyU { };
-
-  cm_unicode = callPackage ../data/fonts/cm-unicode {};
-
-  crimson = callPackage ../data/fonts/crimson {};
-
-  dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts {
-    inherit (perlPackages) FontTTF;
-  });
-
-  # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
-  dejavu_fontsEnv = buildEnv {
-    name = "${dejavu_fonts.name}";
-    paths = [ dejavu_fonts.out ];
-  };
-
-  dina-font = callPackage ../data/fonts/dina { };
-
-  dina-font-pcf = callPackage ../data/fonts/dina-pcf { };
-
   docbook5 = callPackage ../data/sgml+xml/schemas/docbook-5.0 { };
 
   docbook_sgml_dtd_31 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix { };
@@ -12211,274 +12172,72 @@ in
 
   docbook5_xsl = docbook_xsl_ns;
 
-  cabin = callPackage ../data/fonts/cabin { };
-
-  dosis = callPackage ../data/fonts/dosis { };
-
-  dosemu_fonts = callPackage ../data/fonts/dosemu-fonts { };
-
-  eb-garamond = callPackage ../data/fonts/eb-garamond { };
-
   faba-icon-theme = callPackage ../data/icons/faba-icon-theme { };
 
   faba-mono-icons = callPackage ../data/icons/faba-mono-icons { };
 
-  emojione = callPackage ../data/fonts/emojione {
-    inherit (nodePackages) svgo;
-    inherit (pythonPackages) scfbuild;
-  };
-
-  encode-sans = callPackage ../data/fonts/encode-sans { };
-
-  fantasque-sans-mono = callPackage ../data/fonts/fantasque-sans-mono {};
-
-  fira = callPackage ../data/fonts/fira { };
-
-  fira-code = callPackage ../data/fonts/fira-code { };
-
-  fira-mono = callPackage ../data/fonts/fira-mono { };
-
-  font-awesome-ttf = callPackage ../data/fonts/font-awesome-ttf { };
-
-  freefont_ttf = callPackage ../data/fonts/freefont-ttf { };
-
-  font-droid = callPackage ../data/fonts/droid { };
-
   freepats = callPackage ../data/misc/freepats { };
 
-  gentium = callPackage ../data/fonts/gentium {};
-
-  gentium-book-basic = callPackage ../data/fonts/gentium-book-basic {};
-
   geolite-legacy = callPackage ../data/misc/geolite-legacy { };
 
-  gohufont = callPackage ../data/fonts/gohufont { };
-
   gnome_user_docs = callPackage ../data/documentation/gnome-user-docs { };
 
   inherit (gnome3) gsettings_desktop_schemas;
 
-  gyre-fonts = callPackage ../data/fonts/gyre {};
-
-  hack-font = callPackage ../data/fonts/hack { };
-
-  helvetica-neue-lt-std = callPackage ../data/fonts/helvetica-neue-lt-std { };
-
   hicolor_icon_theme = callPackage ../data/icons/hicolor-icon-theme { };
 
-  hanazono = callPackage ../data/fonts/hanazono { };
-
-  inconsolata = callPackage ../data/fonts/inconsolata {};
-  inconsolata-lgc = callPackage ../data/fonts/inconsolata/lgc.nix {};
-
-  iosevka = callPackage ../data/fonts/iosevka { };
-
-  ipafont = callPackage ../data/fonts/ipafont {};
-  ipaexfont = callPackage ../data/fonts/ipaexfont {};
-
-  junicode = callPackage ../data/fonts/junicode { };
-
-  kawkab-mono-font = callPackage ../data/fonts/kawkab-mono {};
-
-  kochi-substitute = callPackage ../data/fonts/kochi-substitute {};
-
-  kochi-substitute-naga10 = callPackage ../data/fonts/kochi-substitute-naga10 {};
-
-  lato = callPackage ../data/fonts/lato {};
-
-  league-of-moveable-type = callPackage ../data/fonts/league-of-moveable-type {};
-
-  liberation_ttf_from_source = callPackage ../data/fonts/redhat-liberation-fonts { };
-  liberation_ttf_binary = callPackage ../data/fonts/redhat-liberation-fonts/binary.nix { };
-  liberation_ttf = liberation_ttf_binary;
-
-  liberationsansnarrow = callPackage ../data/fonts/liberationsansnarrow { };
-  liberationsansnarrow_binary = callPackage ../data/fonts/liberationsansnarrow/binary.nix { };
-
-  libertine = callPackage ../data/fonts/libertine { };
-
-  libre-baskerville = callPackage ../data/fonts/libre-baskerville { };
-
-  libre-bodoni = callPackage ../data/fonts/libre-bodoni { };
-
-  libre-caslon = callPackage ../data/fonts/libre-caslon { };
-
-  libre-franklin = callPackage ../data/fonts/libre-franklin { };
-
-  lmmath = callPackage ../data/fonts/lmodern/lmmath.nix {};
-
-  lmodern = callPackage ../data/fonts/lmodern { };
-
-  lobster-two = callPackage ../data/fonts/lobster-two {};
-
-  # lohit-fonts.assamese lohit-fonts.bengali lohit-fonts.devanagari lohit-fonts.gujarati lohit-fonts.gurmukhi
-  # lohit-fonts.kannada lohit-fonts.malayalam lohit-fonts.marathi lohit-fonts.nepali lohit-fonts.odia
-  # lohit-fonts.tamil-classical lohit-fonts.tamil lohit-fonts.telugu
-  # lohit-fonts.kashmiri lohit-fonts.konkani lohit-fonts.maithili lohit-fonts.sindhi
-  lohit-fonts = recurseIntoAttrs ( callPackages ../data/fonts/lohit-fonts { } );
-
-  marathi-cursive = callPackage ../data/fonts/marathi-cursive { };
-
   man-pages = callPackage ../data/documentation/man-pages { };
 
-  meslo-lg = callPackage ../data/fonts/meslo-lg {};
-
   miscfiles = callPackage ../data/misc/miscfiles { };
 
   media-player-info = callPackage ../data/misc/media-player-info {};
 
   mobile_broadband_provider_info = callPackage ../data/misc/mobile-broadband-provider-info { };
 
-  mononoki = callPackage ../data/fonts/mononoki { };
-
   moka-icon-theme = callPackage ../data/icons/moka-icon-theme { };
 
-  montserrat = callPackage ../data/fonts/montserrat { };
-
-  mph_2b_damase = callPackage ../data/fonts/mph-2b-damase { };
-
-  mplus-outline-fonts = callPackage ../data/fonts/mplus-outline-fonts { };
-
-  mro-unicode = callPackage ../data/fonts/mro-unicode { };
-
   mustache-spec = callPackage ../data/documentation/mustache-spec { };
 
-  nafees = callPackage ../data/fonts/nafees { };
-
-  inherit (callPackages ../data/fonts/noto-fonts {})
-    noto-fonts noto-fonts-cjk noto-fonts-emoji;
-
   numix-icon-theme = callPackage ../data/icons/numix-icon-theme { };
 
   numix-icon-theme-circle = callPackage ../data/icons/numix-icon-theme-circle { };
 
-  oldstandard = callPackage ../data/fonts/oldstandard { };
-
-  oldsindhi = callPackage ../data/fonts/oldsindhi { };
-
-  open-dyslexic = callPackage ../data/fonts/open-dyslexic { };
-
-  opensans-ttf = callPackage ../data/fonts/opensans-ttf { };
-
-  orbitron = callPackage ../data/fonts/orbitron { };
-
-  oxygenfonts = callPackage ../data/fonts/oxygenfonts { };
-
   paper-icon-theme = callPackage ../data/icons/paper-icon-theme { };
 
-  pecita = callPackage ../data/fonts/pecita {};
-
-  paratype-pt-mono = callPackage ../data/fonts/paratype-pt/mono.nix {};
-  paratype-pt-sans = callPackage ../data/fonts/paratype-pt/sans.nix {};
-  paratype-pt-serif = callPackage ../data/fonts/paratype-pt/serif.nix {};
-
-  poly = callPackage ../data/fonts/poly { };
-
   posix_man_pages = callPackage ../data/documentation/man-pages-posix { };
 
-  powerline-fonts = callPackage ../data/fonts/powerline-fonts { };
-
-  profont = callPackage ../data/fonts/profont { };
-
-  proggyfonts = callPackage ../data/fonts/proggyfonts { };
-
-  sampradaya = callPackage ../data/fonts/sampradaya { };
-
   shared_mime_info = callPackage ../data/misc/shared-mime-info { };
 
   shared_desktop_ontologies = callPackage ../data/misc/shared-desktop-ontologies { };
 
-  signwriting = callPackage ../data/fonts/signwriting { };
-
-  soundfont-fluid = callPackage ../data/soundfonts/fluid { };
-
   stdmanpages = callPackage ../data/documentation/std-man-pages { };
 
-  stix-otf = callPackage ../data/fonts/stix-otf { };
-
-  inherit (callPackages ../data/fonts/gdouros { })
-    symbola aegyptus akkadian anatolian maya unidings musica analecta;
-
   iana_etc = callPackage ../data/misc/iana-etc { };
 
   poppler_data = callPackage ../data/misc/poppler-data { };
 
-  quattrocento = callPackage ../data/fonts/quattrocento {};
-
-  quattrocento-sans = callPackage ../data/fonts/quattrocento-sans {};
-
   r3rs = callPackage ../data/documentation/rnrs/r3rs.nix { };
 
   r4rs = callPackage ../data/documentation/rnrs/r4rs.nix { };
 
   r5rs = callPackage ../data/documentation/rnrs/r5rs.nix { };
 
-  roboto = callPackage ../data/fonts/roboto { };
-
-  roboto-mono = callPackage ../data/fonts/roboto-mono { };
-
-  roboto-slab = callPackage ../data/fonts/roboto-slab { };
-
-  hasklig = callPackage ../data/fonts/hasklig {};
-
   sound-theme-freedesktop = callPackage ../data/misc/sound-theme-freedesktop { };
 
-  source-code-pro = callPackage ../data/fonts/source-code-pro {};
-
-  source-sans-pro = callPackage ../data/fonts/source-sans-pro { };
-
-  source-serif-pro = callPackage ../data/fonts/source-serif-pro { };
-
-  sourceHanSansPackages = callPackage ../data/fonts/source-han-sans { };
-  source-han-sans-japanese = sourceHanSansPackages.japanese;
-  source-han-sans-korean = sourceHanSansPackages.korean;
-  source-han-sans-simplified-chinese = sourceHanSansPackages.simplified-chinese;
-  source-han-sans-traditional-chinese = sourceHanSansPackages.traditional-chinese;
-
-  inherit (callPackages ../data/fonts/tai-languages { }) tai-ahom;
-
   tango-icon-theme = callPackage ../data/icons/tango-icon-theme {
     gtk = self.gtk2;
   };
 
   themes = name: callPackage (../data/misc/themes + ("/" + name + ".nix")) {};
 
-  theano = callPackage ../data/fonts/theano { };
-
-  tempora_lgc = callPackage ../data/fonts/tempora-lgc { };
-
-  terminus_font = callPackage ../data/fonts/terminus-font { };
-
-  tipa = callPackage ../data/fonts/tipa { };
-
-  ttf_bitstream_vera = callPackage ../data/fonts/ttf-bitstream-vera { };
-
   tzdata = callPackage ../data/misc/tzdata { };
 
-  ubuntu_font_family = callPackage ../data/fonts/ubuntu-font-family { };
-
-  ucs-fonts = callPackage ../data/fonts/ucs-fonts { };
-
-  uni-vga = callPackage ../data/fonts/uni-vga { };
-
-  unifont = callPackage ../data/fonts/unifont { };
-
-  unifont_upper = callPackage ../data/fonts/unifont_upper { };
-
   vanilla-dmz = callPackage ../data/icons/vanilla-dmz { };
 
-  vistafonts = callPackage ../data/fonts/vista-fonts { };
-
   wireless-regdb = callPackage ../data/misc/wireless-regdb { };
 
-  wqy_microhei = callPackage ../data/fonts/wqy-microhei { };
-
-  wqy_zenhei = callPackage ../data/fonts/wqy-zenhei { };
-
   xhtml1 = callPackage ../data/sgml+xml/schemas/xml-dtd/xhtml1 { };
 
-  xits-math = callPackage ../data/fonts/xits-math { };
-
   xkeyboard_config = xorg.xkeyboardconfig;
 
   xlsx2csv = pythonPackages.xlsx2csv;
@@ -13627,6 +13386,7 @@ in
   gmu = callPackage ../applications/audio/gmu { };
 
   gnash = callPackage ../applications/video/gnash {
+    inherit (fonts) freefont_ttf;
     inherit (gnome2) gtkglext;
     xulrunner = firefox-unwrapped;
   };
@@ -13688,7 +13448,10 @@ in
 
   gollum = callPackage ../applications/misc/gollum { };
 
-  google-chrome = callPackage ../applications/networking/browsers/google-chrome { gconf = gnome2.GConf; };
+  google-chrome = callPackage ../applications/networking/browsers/google-chrome {
+    inherit (fonts) liberation_ttf;
+    gconf = gnome2.GConf;
+  };
 
   google-chrome-beta = google-chrome.override { chromium = chromiumBeta; channel = "beta"; };
 
@@ -14057,7 +13820,7 @@ in
     bluez5 = bluez5_28;
     fontsConf = makeFontsConf {
       fontDirectories = [
-        freefont_ttf xorg.fontmiscmisc
+        fonts.freefont_ttf xorg.fontmiscmisc
       ];
     };
     clucene_core = clucene_core_2;
@@ -14076,7 +13839,7 @@ in
     bluez5 = bluez5_28;
     fontsConf = makeFontsConf {
       fontDirectories = [
-        freefont_ttf xorg.fontmiscmisc
+        fonts.freefont_ttf xorg.fontmiscmisc
       ];
     };
     mdds = mdds_0_12_1;
@@ -14310,6 +14073,7 @@ in
   normalize = callPackage ../applications/audio/normalize { };
 
   mplayer = callPackage ../applications/video/mplayer ({
+    inherit (fonts) freefont_ttf;
     pulseSupport = config.pulseaudio or false;
     libdvdnav = libdvdnav_4_2_1;
   } // (config.mplayer or {}));
@@ -14321,6 +14085,7 @@ in
     };
 
   mpv = callPackage ../applications/video/mpv rec {
+    inherit (fonts) freefont_ttf;
     lua = lua5_1;
     lua5_sockets = lua5_1_sockets;
     youtube-dl = pythonPackages.youtube-dl;
@@ -14939,7 +14704,9 @@ in
 
   seq24 = callPackage ../applications/audio/seq24 { };
 
-  setbfree = callPackage ../applications/audio/setbfree { };
+  setbfree = callPackage ../applications/audio/setbfree {
+    inherit (fonts) ttf_bitstream_vera;
+  };
 
   sflphone = callPackage ../applications/networking/instant-messengers/sflphone {
     gtk = gtk3;
@@ -15479,6 +15246,7 @@ in
   vkeybd = callPackage ../applications/audio/vkeybd {};
 
   vlc = callPackage ../applications/video/vlc {
+    inherit (fonts) freefont_ttf;
     ffmpeg = ffmpeg_2;
     libva = libva-full; # also wants libva-x11
   };
@@ -15645,7 +15413,9 @@ in
 
   x2vnc = callPackage ../tools/X11/x2vnc { };
 
-  x42-plugins = callPackage ../applications/audio/x42-plugins { };
+  x42-plugins = callPackage ../applications/audio/x42-plugins {
+    inherit (fonts) freefont_ttf;
+  };
 
   xaos = callPackage ../applications/graphics/xaos {
     libpng = libpng12;
@@ -15914,7 +15684,9 @@ in
 
   armagetronad = callPackage ../games/armagetronad { };
 
-  arx-libertatis = callPackage ../games/arx-libertatis { };
+  arx-libertatis = callPackage ../games/arx-libertatis {
+    inherit (fonts) dejavu_fonts;
+  };
 
   asc = callPackage ../games/asc {
     lua = lua5_1;
@@ -15991,7 +15763,9 @@ in
     tileMode = true;
   };
 
-  crawl = callPackage ../games/crawl { };
+  crawl = callPackage ../games/crawl {
+    inherit (fonts) dejavu_fonts;
+  };
 
   crrcsim = callPackage ../games/crrcsim {};
 
@@ -16195,6 +15969,7 @@ in
   openspades-git = lowPrio (callPackage ../games/openspades/git.nix {});
 
   openttd = callPackage ../games/openttd {
+    inherit (fonts) soundfont-fluid;
     zlib = zlibStatic;
   };
 
@@ -17072,7 +16847,9 @@ in
   glucose = callPackage ../applications/science/logic/glucose { };
   glucose-syrup = callPackage ../applications/science/logic/glucose/syrup.nix { };
 
-  hol = callPackage ../applications/science/logic/hol { };
+  hol = callPackage ../applications/science/logic/hol {
+    inherit (fonts) liberation_ttf;
+  };
 
   hol_light = callPackage ../applications/science/logic/hol_light {
     camlp5 = ocamlPackages.camlp5_strict;
@@ -17548,8 +17325,6 @@ in
 
   nixos-container = callPackage ../tools/virtualization/nixos-container { };
 
-  norwester-font = callPackage ../data/fonts/norwester  {};
-
   nut = callPackage ../applications/misc/nut { };
 
   solfege = callPackage ../misc/solfege {
@@ -17711,8 +17486,6 @@ in
 
   tetex = callPackage ../tools/typesetting/tex/tetex { libpng = libpng12; };
 
-  tewi-font = callPackage ../data/fonts/tewi  {};
-
   tex4ht = callPackage ../tools/typesetting/tex/tex4ht { };
 
   texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
diff --git a/pkgs/top-level/fonts.nix b/pkgs/top-level/fonts.nix
new file mode 100644
index 000000000000..05d916d23f1f
--- /dev/null
+++ b/pkgs/top-level/fonts.nix
@@ -0,0 +1,268 @@
+{ pkgs, callPackage, callPackages, buildEnv, lowPrio, recurseIntoAttrs
+, nodePackages, perlPackages, pythonPackages }:
+
+rec {
+
+  andagii = callPackage ../data/fonts/andagii { };
+
+  anonymousPro = callPackage ../data/fonts/anonymous-pro { };
+
+  arkpandora_ttf = callPackage ../data/fonts/arkpandora { };
+
+  aurulent-sans = callPackage ../data/fonts/aurulent-sans { };
+
+  baekmuk-ttf = callPackage ../data/fonts/baekmuk-ttf { };
+
+  bakoma_ttf = callPackage ../data/fonts/bakoma-ttf { };
+
+  cabin = callPackage ../data/fonts/cabin { };
+
+  caladea = callPackage ../data/fonts/caladea {};
+
+  cantarell_fonts = callPackage ../data/fonts/cantarell-fonts { };
+
+  carlito = callPackage ../data/fonts/carlito {};
+
+  comfortaa = callPackage ../data/fonts/comfortaa {};
+
+  comic-neue = callPackage ../data/fonts/comic-neue { };
+
+  comic-relief = callPackage ../data/fonts/comic-relief {};
+
+  corefonts = callPackage ../data/fonts/corefonts { };
+
+  culmus = callPackage ../data/fonts/culmus { };
+
+  clearlyU = callPackage ../data/fonts/clearlyU { };
+
+  cm_unicode = callPackage ../data/fonts/cm-unicode {};
+
+  crimson = callPackage ../data/fonts/crimson {};
+
+  dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts {
+    inherit (perlPackages) FontTTF;
+  });
+
+  # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
+  dejavu_fontsEnv = buildEnv {
+    name = "${dejavu_fonts.name}";
+    paths = [ dejavu_fonts.out ];
+  };
+
+  dina-font = callPackage ../data/fonts/dina { };
+
+  dina-font-pcf = callPackage ../data/fonts/dina-pcf { };
+
+  dosis = callPackage ../data/fonts/dosis { };
+
+  dosemu_fonts = callPackage ../data/fonts/dosemu-fonts { };
+
+  eb-garamond = callPackage ../data/fonts/eb-garamond { };
+
+  emojione = callPackage ../data/fonts/emojione {
+    inherit (nodePackages) svgo;
+    inherit (pythonPackages) scfbuild;
+  };
+
+  encode-sans = callPackage ../data/fonts/encode-sans { };
+
+  fantasque-sans-mono = callPackage ../data/fonts/fantasque-sans-mono {};
+
+  fira = callPackage ../data/fonts/fira { };
+
+  fira-code = callPackage ../data/fonts/fira-code { };
+
+  fira-mono = callPackage ../data/fonts/fira-mono { };
+
+  font-awesome-ttf = callPackage ../data/fonts/font-awesome-ttf { };
+
+  freefont_ttf = callPackage ../data/fonts/freefont-ttf { };
+
+  font-droid = callPackage ../data/fonts/droid { };
+
+  gentium = callPackage ../data/fonts/gentium {};
+
+  gentium-book-basic = callPackage ../data/fonts/gentium-book-basic {};
+
+  gohufont = callPackage ../data/fonts/gohufont { };
+
+  google-fonts = callPackage ../data/fonts/google-fonts { };
+
+  gyre-fonts = callPackage ../data/fonts/gyre {};
+
+  hack-font = callPackage ../data/fonts/hack { };
+
+  hasklig = callPackage ../data/fonts/hasklig {};
+
+  helvetica-neue-lt-std = callPackage ../data/fonts/helvetica-neue-lt-std { };
+
+  hanazono = callPackage ../data/fonts/hanazono { };
+
+  inconsolata = callPackage ../data/fonts/inconsolata {};
+  inconsolata-lgc = callPackage ../data/fonts/inconsolata/lgc.nix {};
+
+  iosevka = callPackage ../data/fonts/iosevka { };
+
+  ipafont = callPackage ../data/fonts/ipafont {};
+  ipaexfont = callPackage ../data/fonts/ipaexfont {};
+
+  junicode = callPackage ../data/fonts/junicode { };
+
+  kawkab-mono-font = callPackage ../data/fonts/kawkab-mono {};
+
+  kochi-substitute = callPackage ../data/fonts/kochi-substitute {};
+
+  kochi-substitute-naga10 = callPackage ../data/fonts/kochi-substitute-naga10 {};
+
+  lato = callPackage ../data/fonts/lato {};
+
+  league-of-moveable-type = callPackage ../data/fonts/league-of-moveable-type {};
+
+  liberation_ttf_from_source = callPackage ../data/fonts/redhat-liberation-fonts { };
+  liberation_ttf_binary = callPackage ../data/fonts/redhat-liberation-fonts/binary.nix {
+    inherit liberation_ttf_from_source;
+  };
+  liberation_ttf = liberation_ttf_binary;
+
+  liberationsansnarrow = callPackage ../data/fonts/liberationsansnarrow { };
+  liberationsansnarrow_binary = callPackage ../data/fonts/liberationsansnarrow/binary.nix {
+    inherit liberationsansnarrow;
+  };
+
+  libertine = callPackage ../data/fonts/libertine { };
+
+  libre-baskerville = callPackage ../data/fonts/libre-baskerville { };
+
+  libre-bodoni = callPackage ../data/fonts/libre-bodoni { };
+
+  libre-caslon = callPackage ../data/fonts/libre-caslon { };
+
+  libre-franklin = callPackage ../data/fonts/libre-franklin { };
+
+  lmmath = callPackage ../data/fonts/lmodern/lmmath.nix {};
+
+  lmodern = callPackage ../data/fonts/lmodern { };
+
+  lobster-two = callPackage ../data/fonts/lobster-two {};
+
+  # lohit-fonts.assamese lohit-fonts.bengali lohit-fonts.devanagari lohit-fonts.gujarati lohit-fonts.gurmukhi
+  # lohit-fonts.kannada lohit-fonts.malayalam lohit-fonts.marathi lohit-fonts.nepali lohit-fonts.odia
+  # lohit-fonts.tamil-classical lohit-fonts.tamil lohit-fonts.telugu
+  # lohit-fonts.kashmiri lohit-fonts.konkani lohit-fonts.maithili lohit-fonts.sindhi
+  lohit-fonts = recurseIntoAttrs ( callPackages ../data/fonts/lohit-fonts { } );
+
+  marathi-cursive = callPackage ../data/fonts/marathi-cursive { };
+
+  meslo-lg = callPackage ../data/fonts/meslo-lg {};
+
+  mononoki = callPackage ../data/fonts/mononoki { };
+
+  montserrat = callPackage ../data/fonts/montserrat { };
+
+  mph_2b_damase = callPackage ../data/fonts/mph-2b-damase { };
+
+  mplus-outline-fonts = callPackage ../data/fonts/mplus-outline-fonts { };
+
+  mro-unicode = callPackage ../data/fonts/mro-unicode { };
+
+  nafees = callPackage ../data/fonts/nafees { };
+
+  nerdfonts = callPackage ../data/fonts/nerdfonts { };
+
+  norwester-font = callPackage ../data/fonts/norwester  {};
+
+  inherit (callPackages ../data/fonts/noto-fonts {})
+    noto-fonts noto-fonts-cjk noto-fonts-emoji;
+
+  oldstandard = callPackage ../data/fonts/oldstandard { };
+
+  oldsindhi = callPackage ../data/fonts/oldsindhi { };
+
+  open-dyslexic = callPackage ../data/fonts/open-dyslexic { };
+
+  opensans-ttf = callPackage ../data/fonts/opensans-ttf { };
+
+  orbitron = callPackage ../data/fonts/orbitron { };
+
+  oxygenfonts = callPackage ../data/fonts/oxygenfonts { };
+
+  pecita = callPackage ../data/fonts/pecita {};
+
+  paratype-pt-mono = callPackage ../data/fonts/paratype-pt/mono.nix {};
+  paratype-pt-sans = callPackage ../data/fonts/paratype-pt/sans.nix {};
+  paratype-pt-serif = callPackage ../data/fonts/paratype-pt/serif.nix {};
+
+  poly = callPackage ../data/fonts/poly { };
+
+  powerline-fonts = callPackage ../data/fonts/powerline-fonts { };
+
+  profont = callPackage ../data/fonts/profont { };
+
+  proggyfonts = callPackage ../data/fonts/proggyfonts { };
+
+  sampradaya = callPackage ../data/fonts/sampradaya { };
+
+  signwriting = callPackage ../data/fonts/signwriting { };
+
+  soundfont-fluid = callPackage ../data/soundfonts/fluid { };
+
+  stix-otf = callPackage ../data/fonts/stix-otf { };
+
+  inherit (callPackages ../data/fonts/gdouros { })
+    symbola aegyptus akkadian anatolian maya unidings musica analecta;
+
+  quattrocento = callPackage ../data/fonts/quattrocento {};
+
+  quattrocento-sans = callPackage ../data/fonts/quattrocento-sans {};
+
+  roboto = callPackage ../data/fonts/roboto { };
+
+  roboto-mono = callPackage ../data/fonts/roboto-mono { };
+
+  roboto-slab = callPackage ../data/fonts/roboto-slab { };
+
+  source-code-pro = callPackage ../data/fonts/source-code-pro {};
+
+  source-sans-pro = callPackage ../data/fonts/source-sans-pro { };
+
+  source-serif-pro = callPackage ../data/fonts/source-serif-pro { };
+
+  sourceHanSansPackages = callPackage ../data/fonts/source-han-sans { };
+  source-han-sans-japanese = sourceHanSansPackages.japanese;
+  source-han-sans-korean = sourceHanSansPackages.korean;
+  source-han-sans-simplified-chinese = sourceHanSansPackages.simplified-chinese;
+  source-han-sans-traditional-chinese = sourceHanSansPackages.traditional-chinese;
+
+  inherit (callPackages ../data/fonts/tai-languages { }) tai-ahom;
+
+  tewi-font = callPackage ../data/fonts/tewi {};
+
+  theano = callPackage ../data/fonts/theano { };
+
+  tempora_lgc = callPackage ../data/fonts/tempora-lgc { };
+
+  terminus_font = callPackage ../data/fonts/terminus-font { };
+
+  tipa = callPackage ../data/fonts/tipa { };
+
+  ttf_bitstream_vera = callPackage ../data/fonts/ttf-bitstream-vera { };
+
+  ubuntu_font_family = callPackage ../data/fonts/ubuntu-font-family { };
+
+  ucs-fonts = callPackage ../data/fonts/ucs-fonts { };
+
+  uni-vga = callPackage ../data/fonts/uni-vga { };
+
+  unifont = callPackage ../data/fonts/unifont { };
+
+  unifont_upper = callPackage ../data/fonts/unifont_upper { };
+
+  vistafonts = callPackage ../data/fonts/vista-fonts { };
+
+  wqy_microhei = callPackage ../data/fonts/wqy-microhei { };
+
+  wqy_zenhei = callPackage ../data/fonts/wqy-zenhei { };
+
+  xits-math = callPackage ../data/fonts/xits-math { };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56540965a078..6427576d263c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3164,7 +3164,7 @@ in modules // {
     # checkPhase require at least one 'normal' font and one 'monospace',
     # otherwise glyph tests fails
     FONTCONFIG_FILE = pkgs.makeFontsConf {
-      fontDirectories = [ pkgs.freefont_ttf ];
+      fontDirectories = [ pkgs.fonts.freefont_ttf ];
     };
 
     buildInputs = with self; [ pytest pkgs.glibcLocales ];
