From: "Victor Engmark" <victor.engmark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tks: init at 1.0.32
Date: Tue, 24 Sep 2019 08:58:36 +0000
Message-ID: <69341.patch.b707da142553@nixpkgs.nixlore.dev>
In-Reply-To: <69341@nixpkgs.nixlore.dev>
References: <69341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69341/commits/b707da1425539458bbca2f1027b17c156a866db6
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timekeeping sucks, TKS makes it suck less. You can keep track of your
time in a human-readable file, then run a script to import the data
straight into your timekeeping system.
---
 pkgs/applications/office/tks/default.nix | 94 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/applications/office/tks/default.nix

diff --git a/pkgs/applications/office/tks/default.nix b/pkgs/applications/office/tks/default.nix
new file mode 100644
index 000000000000..c3f90fcce736
--- /dev/null
+++ b/pkgs/applications/office/tks/default.nix
@@ -0,0 +1,94 @@
+{ dpkg, fetchurl, makeWrapper, perl, stdenv }:
+
+let
+  perlEnv = perl.withPackages (p: with p; [
+    CarpClan
+    ClassLoad
+    ClassLoadXS
+    ClassMethodMaker
+    ConfigIniFiles
+    DataOptList
+    DateCalc
+    DBDSQLite
+    DBI
+    DevelGlobalDestruction
+    DevelOverloadInfo
+    EncodeLocale
+    EvalClosure
+    ExporterTiny
+    FileSlurp
+    HTMLForm
+    HTMLParser
+    HTMLTagset
+    HTTPCookies
+    HTTPDate
+    HTTPMessage
+    IPCSystemSimple
+    JSON
+    JSONXS
+    ListMoreUtils
+    LWP
+    LWPProtocolHttps
+    ModernPerl
+    ModuleImplementation
+    ModuleRuntime
+    Moose
+    MROCompat
+    PackageDeprecationManager
+    PackageStash
+    ParamsUtil
+    SubExporter
+    SubExporterProgressive
+    SubIdentify
+    SubInstall
+    SubName
+    TermProgressBar
+    TermReadKey
+    TermReadLineGnu
+    TimeDate
+    TryTiny
+    URI
+    WWWMechanize
+    XMLLibXML
+    XMLSAXBase
+  ]);
+in
+
+stdenv.mkDerivation rec {
+  pname = "tks";
+  version = "1.0.32";
+
+  src = fetchurl {
+    url = "https://debian.catalyst.net.nz/catalyst/dists/stable/catalyst/binary-amd64/tks_${version}_all.deb";
+    sha256 = "b4e288fd1068adbe0cbef12e0a916df20a785d90f7773e862b3c9f3b9528afb6";
+  };
+
+  nativeBuildInputs = [ dpkg makeWrapper ];
+  buildInputs = [ perlEnv ];
+
+  unpackPhase = "dpkg-deb -x ${src} .";
+
+  preConfigure = ''
+    patchShebangs usr/bin/*
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/${perl.libPrefix}
+
+    cp -r usr/bin $out/
+    cp -r usr/share/perl5/TKS $out/${perl.libPrefix}
+
+    sed -i "s|.\+bin/perl|#!${perlEnv}/bin/perl -I $out/${perl.libPrefix}|" $out/bin/*
+    sed -i "s|/usr/bin|$out/bin|g" $out/bin/*
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Timekeeping sucks, TKS makes it suck less";
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.l0b0 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f60d86a23d0..160a333c5abc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6519,6 +6519,8 @@ in
 
   tio = callPackage ../tools/misc/tio { };
 
+  tks = callPackage ../applications/office/tks { };
+
   tldr = callPackage ../tools/misc/tldr { };
 
   tldr-hs = haskellPackages.tldr;
