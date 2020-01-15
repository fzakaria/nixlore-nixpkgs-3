From: "Jade" <jade@bytes.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Renamed and added pcsc support?
Date: Wed, 15 Jan 2020 20:00:40 +0000
Message-ID: <77786.patch.4961d41e1ad6@nixpkgs.nixlore.dev>
In-Reply-To: <77786@nixpkgs.nixlore.dev>
References: <77786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77786/commits/4961d41e1ad625b6b1dd964df5e140e7ea0ac5d1
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsc-safenet/default.nix  | 64 +++++++++++++++++++
 .../safenet-authentication-client/default.nix | 50 ---------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 66 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/tools/security/pcsc-safenet/default.nix
 delete mode 100644 pkgs/tools/security/safenet-authentication-client/default.nix

diff --git a/pkgs/tools/security/pcsc-safenet/default.nix b/pkgs/tools/security/pcsc-safenet/default.nix
new file mode 100644
index 000000000000..344f13a58532
--- /dev/null
+++ b/pkgs/tools/security/pcsc-safenet/default.nix
@@ -0,0 +1,64 @@
+{
+  autoPatchelfHook,
+  dpkg,
+  gtk2,
+  fetchurl, 
+  lib,
+  openssl,
+  pcsclite,
+  stdenv
+}:
+stdenv.mkDerivation rec {
+
+  pname = "pcsc-safenet";
+  version = "9.0.43-0";
+
+  src = fetchurl {
+    url = "https://download.comodo.com/SAC/linux/deb/x64/SafenetAuthenticationClient-${version}_amd64.deb";
+    sha256 = "68ca4046bde6469ecf6694f8eda7ea775e0e0cf1e299135e9f2e413ea1e7c7aa";
+  };
+
+  unpackPhase = ''
+    ${dpkg}/bin/dpkg-deb -x $src .
+    find .
+  '';
+
+  buildInputs = [
+    gtk2
+    openssl
+    pcsclite
+  ];
+
+  runtimeDependencies = [
+    openssl
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+
+  installPhase = ''
+    # Set up for pcsc drivers
+    mkdir -p pcsc/drivers
+    mv usr/share/eToken/drivers/* pcsc/drivers/
+    rm -r usr/share/eToken/drivers
+    
+    # Move binaries  out
+    mv usr/bin bin
+
+    # Move UI to bin
+    mv usr/share/SAC/SACUIProcess bin/
+    rm -r usr/share/SAC
+
+    mkdir $out
+    cp -r {bin,etc,lib,pcsc,usr,var} $out/
+  '';
+
+  meta = with lib; {
+    homepage = "https://safenet.gemalto.com/multi-factor-authentication/security-applications/authentication-client-token-management";
+    description = "Safenet Authentication Client";
+    platforms = [ "x86_64-linux" ];
+    license = licenses.unfree;
+  };
+}
diff --git a/pkgs/tools/security/safenet-authentication-client/default.nix b/pkgs/tools/security/safenet-authentication-client/default.nix
deleted file mode 100644
index 9a52b13403a7..000000000000
--- a/pkgs/tools/security/safenet-authentication-client/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  autoPatchelfHook,
-  dpkg,
-  gtk2,
-  fetchurl, 
-  lib,
-  pcsclite,
-  stdenv
-}:
-stdenv.mkDerivation rec {
-
-  pname = "safenet-authentication-client";
-  version = "9.0.43-0";
-
-  src = fetchurl {
-    url = "https://download.comodo.com/SAC/linux/deb/x64/SafenetAuthenticationClient-${version}_amd64.deb";
-    sha256 = "68ca4046bde6469ecf6694f8eda7ea775e0e0cf1e299135e9f2e413ea1e7c7aa";
-  };
-
-  unpackPhase = ''
-    ${dpkg}/bin/dpkg-deb -x $src .
-    find .
-  '';
-
-  buildInputs = [
-    gtk2
-    pcsclite
-  ];
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-
-  installPhase = ''
-    # Delete usr. It's just symlinks
-    rm -r usr/lib
-    # Move bin out
-    mv usr/bin bin
-    mkdir -p $out
-    cp -r . $out/
-  '';
-
-  meta = with lib; {
-    homepage = "https://safenet.gemalto.com/multi-factor-authentication/security-applications/authentication-client-token-management";
-    description = "Safenet Authentication Client";
-    platforms = [ "x86_64-linux" ];
-    license = licenses.unfree;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca53ca97c6f9..f7e761df498c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4812,6 +4812,8 @@ in
 
   pcsc-cyberjack = callPackage ../tools/security/pcsc-cyberjack { };
 
+  pcsc-safenet = callPackage ../tools/security/pcsc-safenet { };
+
   pcsc-scm-scl011 = callPackage ../tools/security/pcsc-scm-scl011 { };
   ifdnfc = callPackage ../tools/security/ifdnfc { };
 
@@ -5338,8 +5340,6 @@ in
 
   safecopy = callPackage ../tools/system/safecopy { };
 
-  safenet-authentication-client = callPackage ../tools/security/safenet-authentication-client { };
-
   safe-rm = callPackage ../tools/system/safe-rm { };
 
   safeeyes = callPackage ../applications/misc/safeeyes { };
