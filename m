From: "Imran Hossain" <contact@imranhossa.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everdo: init at 1.3.6
Date: Wed, 22 Apr 2020 23:31:37 +0000
Message-ID: <85824.patch.56af79c21574@nixpkgs.nixlore.dev>
In-Reply-To: <85824@nixpkgs.nixlore.dev>
References: <85824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85824/commits/56af79c21574f6a15a78680979c8efaa55e9be54
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/everdo/default.nix | 46 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/office/everdo/default.nix

diff --git a/pkgs/applications/office/everdo/default.nix b/pkgs/applications/office/everdo/default.nix
new file mode 100644
index 000000000000..756e5ea3e79f
--- /dev/null
+++ b/pkgs/applications/office/everdo/default.nix
@@ -0,0 +1,46 @@
+{ appimageTools, fetchurl, lib, gsettings-desktop-schemas, gtk3 }:
+
+let
+  pname = "everdo";
+  version = "1.3.5";
+
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url =
+      "https://d11l8siwmn8w36.cloudfront.net/${version}/Everdo-${version}.AppImage";
+    sha256 = "1h3ljlc7gqfnyycdrwd76r7vwx8mr7br0lvx4g27kzrmm9yr93hp";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit name src;
+  };
+in appimageTools.wrapType2 rec {
+  inherit name src;
+
+  profile = ''
+    export LC_ALL=C.UTF-8
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
+  '';
+
+  multiPkgs = null; # no 32bit needed
+  extraPkgs = p:
+    (appimageTools.defaultFhsEnvArgs.multiPkgs p)
+    ++ [ p.at-spi2-atk p.at-spi2-core ];
+    extraInstallCommands = ''
+      mv $out/bin/{${name},${pname}}
+      install -m 444 -D ${appimageContents}/everdo.desktop $out/share/applications/everdo.desktop
+      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/1024x1024/apps/everdo.png \
+        $out/share/icons/hicolor/1024x1024/apps/everdo.png
+      substituteInPlace $out/share/applications/everdo.desktop \
+        --replace 'Exec=AppRun' 'Exec=${pname}'
+    '';
+
+  meta = with lib; {
+    description = "Todo list and Getting Things Done app";
+    homepage = "https://everdo.net";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ i077 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e48a12a06f61..ef2678b36570 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10244,6 +10244,8 @@ in
 
   eresi = callPackage ../development/tools/analysis/eresi { };
 
+  everdo = callPackages ../applications/office/everdo { };
+
   evmdis = callPackage ../development/tools/analysis/evmdis { };
 
   eweb = callPackage ../development/tools/literate-programming/eweb { };
