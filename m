From: "Jade" <jade@bytes.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added safenet authentication client
Date: Wed, 15 Jan 2020 20:00:39 +0000
Message-ID: <77786.patch.5d285069fac8@nixpkgs.nixlore.dev>
In-Reply-To: <77786@nixpkgs.nixlore.dev>
References: <77786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77786/commits/5d285069fac8b88a1d9403dbfba7dbac5090ec92
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../safenet-authentication-client/default.nix | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/tools/security/safenet-authentication-client/default.nix

diff --git a/pkgs/tools/security/safenet-authentication-client/default.nix b/pkgs/tools/security/safenet-authentication-client/default.nix
new file mode 100644
index 000000000000..9a52b13403a7
--- /dev/null
+++ b/pkgs/tools/security/safenet-authentication-client/default.nix
@@ -0,0 +1,50 @@
+{
+  autoPatchelfHook,
+  dpkg,
+  gtk2,
+  fetchurl, 
+  lib,
+  pcsclite,
+  stdenv
+}:
+stdenv.mkDerivation rec {
+
+  pname = "safenet-authentication-client";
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
+    pcsclite
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+
+  installPhase = ''
+    # Delete usr. It's just symlinks
+    rm -r usr/lib
+    # Move bin out
+    mv usr/bin bin
+    mkdir -p $out
+    cp -r . $out/
+  '';
+
+  meta = with lib; {
+    homepage = "https://safenet.gemalto.com/multi-factor-authentication/security-applications/authentication-client-token-management";
+    description = "Safenet Authentication Client";
+    platforms = [ "x86_64-linux" ];
+    license = licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f25783a71d7..ca53ca97c6f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5338,6 +5338,8 @@ in
 
   safecopy = callPackage ../tools/system/safecopy { };
 
+  safenet-authentication-client = callPackage ../tools/security/safenet-authentication-client { };
+
   safe-rm = callPackage ../tools/system/safe-rm { };
 
   safeeyes = callPackage ../applications/misc/safeeyes { };
