From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/47] Add support for Emacs' package.el. Currently only for emacs24.
Date: Sat, 22 Jun 2013 00:04:28 +0000
Message-ID: <664.patch.9db63bfb0598@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/9db63bfb059805e7ff242172b220060926bf2a9e
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 .../applications/editors/emacs-24/default.nix |  28 ++++-
 .../editors/emacs-24/setup-hook.sh            |   5 +
 .../emacs-modes/package-el/default.nix        |  49 ++++++++
 pkgs/top-level/all-packages.nix               | 104 +---------------
 pkgs/top-level/emacs-packages.nix             | 115 ++++++++++++++++++
 5 files changed, 197 insertions(+), 104 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs-24/setup-hook.sh
 create mode 100644 pkgs/applications/editors/emacs-modes/package-el/default.nix
 create mode 100644 pkgs/top-level/emacs-packages.nix

diff --git a/pkgs/applications/editors/emacs-24/default.nix b/pkgs/applications/editors/emacs-24/default.nix
index a781cb373466..b98da985bc4b 100644
--- a/pkgs/applications/editors/emacs-24/default.nix
+++ b/pkgs/applications/editors/emacs-24/default.nix
@@ -32,16 +32,34 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optional (stdenv ? glibc)
          [ "--with-crt-dir=${stdenv.glibc}/lib" ];
 
+  # Note: the usual backtick-apostrophe notation for elisp variables
+  # and functions in comments is broken in Nix expressions.
   postInstall = ''
     cat >$out/share/emacs/site-lisp/site-start.el <<EOF
-;; nixos specific load-path
-(when (getenv "NIX_PROFILES") (setq load-path
-                      (append (reverse (mapcar (lambda (x) (concat x "/share/emacs/site-lisp/"))
-                                               (split-string (getenv "NIX_PROFILES"))))
-                       load-path)))
+;; NixOS specific load-path and package-directory-list
+(when (getenv "NIX_PROFILES")
+    ;; Add profile directories load-path
+    (setq load-path
+          (append (reverse (mapcar (lambda (x) (concat x "/share/emacs/site-lisp/"))
+                                   nix-profiles))
+                  load-path))
+    ;; Add profile directories to package-directory-list for package.el
+    (eval-after-load 'package
+      '(setq package-directory-list
+             (append (mapcar (lambda (x) (concat x "/share/emacs/elpa/"))
+                             (split-string (getenv "NIX_PROFILES")))
+                     package-directory-list))))
+
+;;; Add package-directories added via Emacs' setupHook to package-directory-list
+(eval-after-load 'package
+  '(setq package-directory-list
+         (append (split-string (or (getenv "EMACS_PACKAGE_EL_PACKAGES") "") ":")
+                 package-directory-list)))
 EOF
   '';
 
+  setupHook = ./setup-hook.sh;
+
   doCheck = true;
 
   meta = {
diff --git a/pkgs/applications/editors/emacs-24/setup-hook.sh b/pkgs/applications/editors/emacs-24/setup-hook.sh
new file mode 100644
index 000000000000..f13db0813c7c
--- /dev/null
+++ b/pkgs/applications/editors/emacs-24/setup-hook.sh
@@ -0,0 +1,5 @@
+addEmacsPackageElPath() {
+    addToSearchPath EMACS_PACKAGE_EL_PACKAGES $1/share/emacs/elpa/
+}
+
+envHooks=(${envHooks[@]} addEmacsPackageElPath)
diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
new file mode 100644
index 000000000000..7756f119f24a
--- /dev/null
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, runCommand, emacs, gnutar}:
+
+args @ { name, src, deps ? [], flags ? [], ... }:
+
+with stdenv.lib;
+
+let
+  requireName = (builtins.parseDrvName name).name;
+  packageFile = concatStringsSep "." [name (last (splitString "." src.name))];
+in
+stdenv.mkDerivation ({
+
+  unpackPhase = ''
+    # This is actually a hack. `
+    cp -v ${src} ${packageFile};
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -pv $out/share/emacs/elpa/
+    ${emacs}/bin/emacs --batch --eval '
+      (progn
+        (setq debug-on-error t)
+        (load "'${emacs}/share/emacs/site-lisp/site-start.el'")
+        (setq package-user-dir (expand-file-name "'./share/emacs/elpa/'"))
+        (require (quote package))
+        (package-initialize)
+        (package-install-file "./${packageFile}"))'
+    rm ./${packageFile}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    cp -r * $out/
+    runHook postInstall
+  '';
+
+  preFixup = ''
+  '';
+} // args // {
+  # Run the emacs setup hook when this package is a build input
+  propagatedBuildInputs = (args.propagatedBuildInputs or []) ++ [ emacs ];
+
+  # # Make buildEmacsPackage Package useful with --run-env
+  buildInputs = (args.buildInputs or []) ++ deps;
+} )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 833417518993..fa1942a92b17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7053,108 +7053,14 @@ let
     imagemagick = null;
   };
 
-  emacsPackages = emacs: self: let callPackage = newScope self; in rec {
+  emacsPackages = emacs: self: import ./emacs-packages.nix {
+    inherit pkgs;
     inherit emacs;
-
-    autoComplete = callPackage ../applications/editors/emacs-modes/auto-complete { };
-
-    bbdb = callPackage ../applications/editors/emacs-modes/bbdb { };
-
-    cedet = callPackage ../applications/editors/emacs-modes/cedet { };
-
-    calfw = callPackage ../applications/editors/emacs-modes/calfw { };
-
-    coffee = callPackage ../applications/editors/emacs-modes/coffee { };
-
-    colorTheme = callPackage ../applications/editors/emacs-modes/color-theme { };
-
-    cua = callPackage ../applications/editors/emacs-modes/cua { };
-
-    # ecb = callPackage ../applications/editors/emacs-modes/ecb { };
-
-    jabber = callPackage ../applications/editors/emacs-modes/jabber { };
-
-    emacsClangCompleteAsync = callPackage ../applications/editors/emacs-modes/emacs-clang-complete-async { };
-
-    emacsSessionManagement = callPackage ../applications/editors/emacs-modes/session-management-for-emacs { };
-
-    emacsw3m = callPackage ../applications/editors/emacs-modes/emacs-w3m { };
-
-    emms = callPackage ../applications/editors/emacs-modes/emms { };
-
-    flymakeCursor = callPackage ../applications/editors/emacs-modes/flymake-cursor { };
-
-    gh = callPackage ../applications/editors/emacs-modes/gh { };
-
-    graphvizDot = callPackage ../applications/editors/emacs-modes/graphviz-dot { };
-
-    gist = callPackage ../applications/editors/emacs-modes/gist { };
-
-    jade = callPackage ../applications/editors/emacs-modes/jade { };
-
-    jdee = callPackage ../applications/editors/emacs-modes/jdee {
-      # Requires Emacs 23, for `avl-tree'.
-    };
-
-    js2 = callPackage ../applications/editors/emacs-modes/js2 { };
-
-    stratego = callPackage ../applications/editors/emacs-modes/stratego { };
-
-    haskellMode = callPackage ../applications/editors/emacs-modes/haskell { };
-
-    ocamlMode = callPackage ../applications/editors/emacs-modes/ocaml { };
-
-    tuaregMode = callPackage ../applications/editors/emacs-modes/tuareg { };
-
-    hol_light_mode = callPackage ../applications/editors/emacs-modes/hol_light { };
-
-    htmlize = callPackage ../applications/editors/emacs-modes/htmlize { };
-
-    logito = callPackage ../applications/editors/emacs-modes/logito { };
-
-    loremIpsum = callPackage ../applications/editors/emacs-modes/lorem-ipsum { };
-
-    magit = callPackage ../applications/editors/emacs-modes/magit { };
-
-    maudeMode = callPackage ../applications/editors/emacs-modes/maude { };
-
-    notmuch = callPackage ../applications/networking/mailreaders/notmuch { };
-
-    # This is usually a newer version of Org-Mode than that found in GNU Emacs, so
-    # we want it to have higher precedence.
-    org = hiPrio (callPackage ../applications/editors/emacs-modes/org { });
-
-    org2blog = callPackage ../applications/editors/emacs-modes/org2blog { };
-
-    pcache = callPackage ../applications/editors/emacs-modes/pcache { };
-
-    phpMode = callPackage ../applications/editors/emacs-modes/php { };
-
-    prologMode = callPackage ../applications/editors/emacs-modes/prolog { };
-
-    proofgeneral = callPackage ../applications/editors/emacs-modes/proofgeneral {
-      texLive = pkgs.texLiveAggregationFun {
-        paths = [ pkgs.texLive pkgs.texLiveCMSuper ];
-      };
-    };
-
-    quack = callPackage ../applications/editors/emacs-modes/quack { };
-
-    rectMark = callPackage ../applications/editors/emacs-modes/rect-mark { };
-
-    remember = callPackage ../applications/editors/emacs-modes/remember { };
-
-    rudel = callPackage ../applications/editors/emacs-modes/rudel { };
-
-    scalaMode = callPackage ../applications/editors/emacs-modes/scala-mode { };
-
-    sunriseCommander = callPackage ../applications/editors/emacs-modes/sunrise-commander { };
-
-    xmlRpc = callPackage ../applications/editors/emacs-modes/xml-rpc { };
+    callPackage = newScope self;
   };
 
-  emacs23Packages = emacsPackages emacs23 pkgs.emacs23Packages;
-  emacs24Packages = recurseIntoAttrs (emacsPackages emacs24 pkgs.emacs24Packages);
+  emacs23Packages = (emacsPackages emacs23 pkgs.emacs23Packages);
+  emacs24Packages = (emacsPackages emacs24 pkgs.emacs24Packages);
 
   epdfview = callPackage ../applications/misc/epdfview { };
 
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
new file mode 100644
index 000000000000..74a1f40323b2
--- /dev/null
+++ b/pkgs/top-level/emacs-packages.nix
@@ -0,0 +1,115 @@
+{ pkgs, emacs, callPackage }:
+let
+  stdenv = pkgs.stdenv;
+  fetchurl = pkgs.fetchurl;
+in
+rec {
+  buildEmacsPackage = import ../applications/editors/emacs-modes/package-el {
+    inherit stdenv;
+    inherit emacs;
+    inherit (pkgs) runCommand;
+    inherit (pkgs) gnutar;
+  };
+
+  # inherit (pkgs) callPackage;
+  inherit (pkgs.lib) lowPrio hiPrio;
+
+  elisp-slime-nav = buildEmacsPackage {
+    name = "elisp-slime-nav-0.5";
+    src = fetchurl {
+      url = "http://marmalade-repo.org/packages/elisp-slime-nav-0.5.el";
+      sha256 = "1lflivm8kjr1kn8h2azbb1f53ca8az2gf9ffrqzc0ys1hdz585f6";
+    };
+
+    deps = [cl-lib];
+  };
+
+  cl-lib = buildEmacsPackage {
+    name = "cl-lib-0.3";
+    src = fetchurl {
+      url = "http://elpa.gnu.org/packages/cl-lib-0.3.el";
+      sha256 = "1k7wkm7xf918ivgvf0mk8m18y66z07xjg8lhrh43v3byibhc75kd";
+    };
+  };
+
+  s = buildEmacsPackage {
+    name = "s-1.3.1";
+    src = fetchurl {
+      url = "http://marmalade-repo.org/packages/s-1.3.1.el";
+      sha256 = "0n0xvdaldx1w2b2xs9ap1l0aslaj74bypphjfpc31hdfwpz8kjbi";
+    };
+  };
+
+  tracking = buildEmacsPackage {
+    name = "tracking-1.2";
+    src = fetchurl {
+      url = "http://marmalade-repo.org/packages/tracking-1.2.el";
+      sha256 = "11kba4g6fx0wq7viang1aqk1v5h0abaj30qpl5gbackwwb3rd5pw";
+    };
+  };
+
+  weechat-el = buildEmacsPackage {
+    name = "weechat-0.2";
+    src = fetchurl {
+      url = "http://marmalade-repo.org/packages/weechat-0.2.tar";
+      sha256 = "09sgihahc427w72wpmdac3zl024cpgv24r8mhkj8fsv3k1b0b51j";
+    };
+
+    deps = [ cl-lib s tracking ];
+  };
+
+  # Legacy emacs packages from all-packages.nix (not yet built via package.el)
+
+  autoComplete = callPackage ../applications/editors/emacs-modes/auto-complete { };
+  bbdb = callPackage ../applications/editors/emacs-modes/bbdb { };
+  cedet = callPackage ../applications/editors/emacs-modes/cedet { };
+  calfw = callPackage ../applications/editors/emacs-modes/calfw { };
+  coffee = callPackage ../applications/editors/emacs-modes/coffee { };
+  colorTheme = callPackage ../applications/editors/emacs-modes/color-theme { };
+  cua = callPackage ../applications/editors/emacs-modes/cua { };
+  # ecb = callPackage ../applications/editors/emacs-modes/ecb { };
+  jabber = callPackage ../applications/editors/emacs-modes/jabber { };
+  emacsClangCompleteAsync = callPackage ../applications/editors/emacs-modes/emacs-clang-complete-async { };
+  emacsSessionManagement = callPackage ../applications/editors/emacs-modes/session-management-for-emacs { };
+  emacsw3m = callPackage ../applications/editors/emacs-modes/emacs-w3m { };
+  emms = callPackage ../applications/editors/emacs-modes/emms { };
+  flymakeCursor = callPackage ../applications/editors/emacs-modes/flymake-cursor { };
+  gh = callPackage ../applications/editors/emacs-modes/gh { };
+  graphvizDot = callPackage ../applications/editors/emacs-modes/graphviz-dot { };
+  gist = callPackage ../applications/editors/emacs-modes/gist { };
+  jade = callPackage ../applications/editors/emacs-modes/jade { };
+  jdee = callPackage ../applications/editors/emacs-modes/jdee {
+    # Requires Emacs 23, for `avl-tree'.
+  };
+  js2 = callPackage ../applications/editors/emacs-modes/js2 { };
+  stratego = callPackage ../applications/editors/emacs-modes/stratego { };
+  haskellMode = callPackage ../applications/editors/emacs-modes/haskell { };
+  ocamlMode = callPackage ../applications/editors/emacs-modes/ocaml { };
+  tuaregMode = callPackage ../applications/editors/emacs-modes/tuareg { };
+  hol_light_mode = callPackage ../applications/editors/emacs-modes/hol_light { };
+  htmlize = callPackage ../applications/editors/emacs-modes/htmlize { };
+  logito = callPackage ../applications/editors/emacs-modes/logito { };
+  loremIpsum = callPackage ../applications/editors/emacs-modes/lorem-ipsum { };
+  magit = callPackage ../applications/editors/emacs-modes/magit { };
+  maudeMode = callPackage ../applications/editors/emacs-modes/maude { };
+  notmuch = callPackage ../applications/networking/mailreaders/notmuch { };
+  # This is usually a newer version of Org-Mode than that found in GNU Emacs, so
+  # we want it to have higher precedence.
+  org = hiPrio (callPackage ../applications/editors/emacs-modes/org { });
+  org2blog = callPackage ../applications/editors/emacs-modes/org2blog { };
+  pcache = callPackage ../applications/editors/emacs-modes/pcache { };
+  phpMode = callPackage ../applications/editors/emacs-modes/php { };
+  prologMode = callPackage ../applications/editors/emacs-modes/prolog { };
+  proofgeneral = callPackage ../applications/editors/emacs-modes/proofgeneral {
+    texLive = pkgs.texLiveAggregationFun {
+      paths = [ pkgs.texLive pkgs.texLiveCMSuper ];
+    };
+  };
+  quack = callPackage ../applications/editors/emacs-modes/quack { };
+  rectMark = callPackage ../applications/editors/emacs-modes/rect-mark { };
+  remember = callPackage ../applications/editors/emacs-modes/remember { };
+  rudel = callPackage ../applications/editors/emacs-modes/rudel { };
+  scalaMode = callPackage ../applications/editors/emacs-modes/scala-mode { };
+  sunriseCommander = callPackage ../applications/editors/emacs-modes/sunrise-commander { };
+  xmlRpc = callPackage ../applications/editors/emacs-modes/xml-rpc { };
+} 
