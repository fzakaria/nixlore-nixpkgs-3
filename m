From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] guix: init at 1.1.0
Date: Wed, 01 Apr 2020 17:07:46 +0000
Message-ID: <84004.patch.6c1697d3f792@nixpkgs.nixlore.dev>
In-Reply-To: <84004@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004/commits/6c1697d3f792210226f9561438906a2ef0e8b491
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guile-modules/guile-git/default.nix       |  4 +
 .../tools/package-management/guix/default.nix | 81 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 87 insertions(+)
 create mode 100644 pkgs/tools/package-management/guix/default.nix

diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
index df25edbf5123..eb2e1b1d6b8a 100644
--- a/pkgs/development/guile-modules/guile-git/default.nix
+++ b/pkgs/development/guile-modules/guile-git/default.nix
@@ -42,6 +42,10 @@ in stdenv.mkDerivation rec {
   buildInputs = [ guile ];
   propagatedBuildInputs = [ libgit2 bytestructures ];
 
+  passthru = {
+    inherit bytestructures;
+  };
+
   meta = with stdenv.lib; {
     description = "Bindings to Libgit2 for GNU Guile";
     homepage = "https://gitlab.com/guile-git/guile-git";
diff --git a/pkgs/tools/package-management/guix/default.nix b/pkgs/tools/package-management/guix/default.nix
new file mode 100644
index 000000000000..1ec564da1481
--- /dev/null
+++ b/pkgs/tools/package-management/guix/default.nix
@@ -0,0 +1,81 @@
+{ stdenv, pkgs, lib, fetchurl, pkg-config, makeWrapper, zlib, bzip2, guile
+, guile-gcrypt, guile-git, guile-json, guile-sqlite3, guile-ssh, gnutls
+, storeDir ? null, stateDir ? null }:
+
+let
+  guile-gnutls = (gnutls.override {
+    inherit guile;
+    guileBindings = true;
+  }).overrideAttrs (attrs: {
+    # Workaround until https://github.com/NixOS/nixpkgs/pull/80206 is allowed in
+    configureFlags = [
+      "--with-guile-site-dir=\${out}/share/guile/site"
+      "--with-guile-site-ccache-dir=\${out}/share/guile/ccache"
+      "--with-guile-extension-dir=\${out}/lib/guile/extensions"
+    ];
+  });
+in stdenv.mkDerivation rec {
+  pname = "guix";
+  version = "1.1.0";
+
+  src = fetchurl {
+    url = "mirror://gnu/guix/${pname}-${version}.tar.gz";
+    sha256 = "03v48cq94678pi7bkdjfwksrq40lr6q38s38jxh7qjdcyipi0naw";
+  };
+
+  postConfigure = ''
+    sed -i '/guilemoduledir\s*=/s%=.*%=''${out}/share/guile/site%' Makefile;
+    sed -i '/guileobjectdir\s*=/s%=.*%=''${out}/share/guile/ccache%' Makefile;
+  '';
+
+  modules = [
+    guile-gcrypt guile-git guile-json guile-sqlite3 guile-ssh guile-gnutls.out guile-git.bytestructures
+  ];
+
+  nativeBuildInputs = [ pkg-config makeWrapper ];
+  buildInputs = [ zlib bzip2 ] ++ modules;
+  propagatedBuildInputs = [ guile ];
+
+  GUILE_LOAD_PATH = let
+    guilePath = [
+      "\${out}/share/guile/site"
+      "${guile-gnutls.out}/lib/guile/extensions"
+    ] ++ (lib.concatMap (module: [
+      "${module}/share/guile/site"
+    ]) modules);
+  in "${lib.concatStringsSep ":" guilePath}";
+  GUILE_LOAD_COMPILED_PATH = let
+    guilePath = [
+      "\${out}/share/guile/ccache"
+      "${guile-gnutls.out}/lib/guile/extensions"
+    ] ++ (lib.concatMap (module: [
+      "${module}/share/guile/ccache"
+    ]) modules);
+  in "${lib.concatStringsSep ":" guilePath}";
+
+  configureFlags = []
+    ++ lib.optional (storeDir != null) "--with-store-dir=${storeDir}"
+    ++ lib.optional (stateDir != null) "--localstatedir=${stateDir}";
+
+  postInstall = ''
+    wrapProgram $out/bin/guix \
+      --prefix GUILE_LOAD_PATH : "${GUILE_LOAD_PATH}" \
+      --prefix GUILE_LOAD_COMPILED_PATH : "${GUILE_LOAD_COMPILED_PATH}"
+
+    wrapProgram $out/bin/guix-daemon \
+      --prefix GUILE_LOAD_PATH : "${GUILE_LOAD_PATH}" \
+      --prefix GUILE_LOAD_COMPILED_PATH : "${GUILE_LOAD_COMPILED_PATH}"
+  '';
+
+  passthru = {
+    inherit guile;
+  };
+
+  meta = with lib; {
+    description = "Functional package manager for installed software packages and versions";
+    homepage = "https://guix.gnu.org/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ bqv ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 573ab360e5a4..039b000f9243 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9728,6 +9728,8 @@ in
     guile = guile_2_0;
   };
 
+  guix = callPackage ../tools/package-management/guix { };
+
   inav = callPackage ../development/misc/stm32/inav {
     gcc-arm-embedded = pkgsCross.arm-embedded.buildPackages.gcc;
     binutils-arm-embedded = pkgsCross.arm-embedded.buildPackages.binutils;
