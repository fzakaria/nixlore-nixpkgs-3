From: "victor" <victor.gevers@minbzk.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taniumclient: init at 7.9.4.6298
Date: Wed, 30 Dec 2026 00:06:31 +0000
Message-ID: <609208.patch.7039adb03e23@nixpkgs.nixlore.dev>
In-Reply-To: <609208@nixpkgs.nixlore.dev>
References: <609208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609208/commits/7039adb03e23695b971fa81aa96649c10d22fba9
X-GitHub-Login: cookiemonster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 pkgs/by-name/ta/taniumclient/package.nix | 53 ++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ta/taniumclient/package.nix

diff --git a/pkgs/by-name/ta/taniumclient/package.nix b/pkgs/by-name/ta/taniumclient/package.nix
new file mode 100644
index 000000000000..dfc0b51d596f
--- /dev/null
+++ b/pkgs/by-name/ta/taniumclient/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  requireFile,
+  dpkg,
+  patchelf,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "taniumclient";
+  version = "7.9.4.6298";
+
+  src = requireFile rec {
+    name = "taniumclient_${finalAttrs.version}-debian13_amd64.deb";
+    hash = "sha256-b81AoUh6K6ay62b2b7BiVmrrUjrleiu+ldn5iH/sIMw=";
+    message = ''
+      In Tanium Client Management, select Download Installers > Download Linux Package.
+      Extract ${name} from the bundle and import it with:
+        nix-store --add-fixed sha256 ${name}
+    '';
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    patchelf
+  ];
+
+  dontUnpack = true;
+  # The vendor signs the bundled libraries, including the FIPS provider.
+  # Leave them byte-identical and preserve the executables' $ORIGIN runpath.
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    dpkg-deb -x "$src" payload
+    mkdir -p "$out/libexec"
+    mv payload/opt/Tanium/TaniumClient "$out/libexec/"
+    for exe in TaniumClient TaniumSpawnHelper; do
+      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} "$out/libexec/TaniumClient/$exe"
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Endpoint management client for the Tanium platform";
+    homepage = "https://www.tanium.com/";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.cookiemonster ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
