From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ykchalresp-nfc: init at 0.1.0
Date: Sun, 20 Oct 2019 01:00:32 +0000
Message-ID: <71412.patch.32e012fa0372@nixpkgs.nixlore.dev>
In-Reply-To: <71412@nixpkgs.nixlore.dev>
References: <71412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71412/commits/32e012fa03729961e11d3900e354bad09ec3a14a
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ykchalresp-nfc.nix                        | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/yubikey-personalization/ykchalresp-nfc.nix

diff --git a/pkgs/tools/misc/yubikey-personalization/ykchalresp-nfc.nix b/pkgs/tools/misc/yubikey-personalization/ykchalresp-nfc.nix
new file mode 100644
index 000000000000..be519c16f9a0
--- /dev/null
+++ b/pkgs/tools/misc/yubikey-personalization/ykchalresp-nfc.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub
+, cmake, gengetopt
+, libnfc, libusb }:
+
+stdenv.mkDerivation rec {
+  pname = "ykchalresp-nfc";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Frederick888";
+    repo = "ykchalresp-nfc";
+    rev = "v${version}";
+    sha256 = "0q5j4k88cbrpz9kypdhkf03m7wdhzpvs1zj4m7sdhyhgf5yvhqgr";
+  };
+
+  buildInputs = [ libnfc libusb ];
+
+  nativeBuildInputs = [ cmake gengetopt ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp --target-directory=$out/bin ykchalresp-nfc
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Perform challenge response using YubiKey via NFC.";
+    homepage = https://github.com/Frederick888/ykchalresp-nfc;
+    platforms = platforms.linux;
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e66e829d5e92..0825d0ae0a9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14364,6 +14364,8 @@ in
 
   yubikey-personalization-gui = libsForQt5.callPackage ../tools/misc/yubikey-personalization-gui { };
 
+  ykchalresp-nfc = callPackage ../tools/misc/yubikey-personalization/ykchalresp-nfc.nix { };
+
   zeitgeist = callPackage ../development/libraries/zeitgeist { };
 
   zlib = callPackage ../development/libraries/zlib { };
