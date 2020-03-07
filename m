From: "be7a" <bela.stoyan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sia-ui: init at 1.4.3
Date: Sat, 07 Mar 2020 14:44:09 +0000
Message-ID: <81976.patch.7d1359a0831f@nixpkgs.nixlore.dev>
In-Reply-To: <81976@nixpkgs.nixlore.dev>
References: <81976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81976/commits/7d1359a0831fd8d6fc0594418a8ee9e112643b97
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/sia-ui/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/blockchains/sia-ui/default.nix

diff --git a/pkgs/applications/blockchains/sia-ui/default.nix b/pkgs/applications/blockchains/sia-ui/default.nix
new file mode 100644
index 000000000000..75aad5b80996
--- /dev/null
+++ b/pkgs/applications/blockchains/sia-ui/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, makeDesktopItem, appimageTools }:
+
+let
+  pname = "sia-ui";
+  version = "1.4.3";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://sia.tech/releases/Sia-UI-v${version}.AppImage";
+    sha256 = "3ab7905f9075dd6a80953d1427bbc99ce1fc48f60d135bcfb136dcd267b11671";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit name src;
+  };
+in appimageTools.wrapType2 rec {
+  inherit name src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/sia-ui.desktop $out/share/applications/sia-ui.desktop
+    install -m 444 -D ${appimageContents}/sia-ui.png $out/share/icons/hicolor/512x512/apps/sia-ui.png
+    substituteInPlace $out/share/applications/sia-ui.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A electron webapp to manage and interface with the Sia daemon";
+    homepage = "https://sia.tech/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ be7a ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a00adec661d1..8dec0c371133 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6448,6 +6448,8 @@ in
 
   shunit2 = callPackage ../tools/misc/shunit2 { };
 
+  sia-ui = callPackage ../applications/blockchains/sia-ui { };
+
   sic = callPackage ../applications/networking/irc/sic { };
 
   siege = callPackage ../tools/networking/siege {};
