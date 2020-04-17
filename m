From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] guix: init at 1.1.0
Date: Fri, 17 Apr 2020 21:30:47 +0000
Message-ID: <85463.patch.ea1769e05bb7@nixpkgs.nixlore.dev>
In-Reply-To: <85463@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463/commits/ea1769e05bb716135fb35ecf1af83a253888a053
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/package-management/guix/default.nix | 80 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/tools/package-management/guix/default.nix

diff --git a/pkgs/tools/package-management/guix/default.nix b/pkgs/tools/package-management/guix/default.nix
new file mode 100644
index 000000000000..f44aed75b281
--- /dev/null
+++ b/pkgs/tools/package-management/guix/default.nix
@@ -0,0 +1,80 @@
+{ stdenv, pkgs, lib, fetchurl, pkg-config, makeWrapper, zlib, bzip2, guile
+, guile-gcrypt, guile-git, guile-json, guile-sqlite3, guile-ssh, gnutls, scheme-bytestructures
+, storeDir ? null, stateDir ? null }:
+
+let
+  guile-gnutls = (gnutls.override {
+    inherit guile;
+    guileBindings = true;
+  }).overrideAttrs (attrs: {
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
+    guile-gcrypt guile-git guile-json guile-sqlite3 guile-ssh guile-gnutls.out scheme-bytestructures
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
+    description = "A transactional package manager for an advanced distribution of the GNU system";
+    homepage = "https://guix.gnu.org/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ bqv ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ddff250a598..0ee8f53d51f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9729,6 +9729,8 @@ in
     guile = guile_2_0;
   };
 
+  guix = callPackage ../tools/package-management/guix { };
+
   inav = callPackage ../development/misc/stm32/inav {
     gcc-arm-embedded = pkgsCross.arm-embedded.buildPackages.gcc;
     binutils-arm-embedded = pkgsCross.arm-embedded.buildPackages.binutils;
