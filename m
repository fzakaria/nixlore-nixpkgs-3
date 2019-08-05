From: "angristan" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coinomi: init at 1.0.11
Date: Mon, 05 Aug 2019 15:52:15 +0000
Message-ID: <66083.patch.2a880a46812b@nixpkgs.nixlore.dev>
In-Reply-To: <66083@nixpkgs.nixlore.dev>
References: <66083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66083/commits/2a880a46812b36d1486e11f7dff813efb3fbc742
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/altcoins/coinomi/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/altcoins/coinomi/default.nix

diff --git a/pkgs/applications/altcoins/coinomi/default.nix b/pkgs/applications/altcoins/coinomi/default.nix
new file mode 100644
index 000000000000..bbeec468a83b
--- /dev/null
+++ b/pkgs/applications/altcoins/coinomi/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, jre, makeWrapper }:
+
+let
+  rpath = stdenv.lib.makeLibraryPath [ stdenv.cc.cc ];
+in
+  stdenv.mkDerivation rec {
+    pname = "coinomi";
+    version = "1.0.11";
+
+    src = fetchurl {
+      url = "https://binaries.coinomi.com/desktop/coinomi-wallet-${version}-linux64.tar.gz";
+      sha256 = "2547c71103c20699f4325098fbe5e6be4bbf1949a3ad71a3c7c66e0f09fa1819";
+    };
+
+    sourceRoot = ".";
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    installPhase = ''
+      mkdir -p $out/bin $out/share/applications
+      cd Coinomi
+      cp -r . $out
+      ln -s $out/Coinomi $out/bin/Coinomi
+      ln -s $out/coinomi-wallet.desktop $out/share/applications
+    '';
+
+    postFixup = ''
+      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/Coinomi
+      patchelf --set-rpath "${rpath}" $out/Coinomi
+    '';
+
+    meta = with stdenv.lib; {
+      homepage = "https://www.coinomi.com/";
+      description = "Securely store, manage and exchange Bitcoin, Ethereum, and more than 1,500 other blockchain assets.";
+      license = licenses.unfree;
+      platforms = platforms.linux;
+      maintainers = [ maintainers.angristan ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77563721c587..3285f558b02f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2369,6 +2369,8 @@ in
 
   cocoapods-beta = lowPrio (callPackage ../development/mobile/cocoapods { beta = true; });
 
+  coinomi = callPackage ../applications/altcoins/coinomi { };
+
   compass = callPackage ../development/tools/compass { };
 
   conda = callPackage ../tools/package-management/conda { };
