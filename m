From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] session-desktop: init at 1.0.5
Date: Sun, 29 Mar 2020 17:05:22 +0000
Message-ID: <83698.patch.052d7978a52d@nixpkgs.nixlore.dev>
In-Reply-To: <83698@nixpkgs.nixlore.dev>
References: <83698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83698/commits/052d7978a52ddf7281f87c796b988241f411ac5f
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../session-desktop/default.nix               | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/session-desktop/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
new file mode 100644
index 000000000000..3ad6ea3f8480
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, fetchurl
+, appimageTools
+}:
+
+let
+  pname = "session-messenger-desktop";
+  version = "1.0.5";
+  name="${pname}-${version}.AppImage";
+  src = fetchurl {
+    url = "https://github.com/loki-project/session-desktop/releases/download/v${version}/session-messenger-desktop-linux-x86_64-${version}.AppImage";
+    sha256 = "55c7dcccafda186e5cae681d3256ead38aba58885896a94a4c26e96a334061c6";
+    name="${pname}-${version}.AppImage";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit name src;
+  };
+
+in appimageTools.wrapType2 {
+  inherit name src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/session.desktop
+    install -m 444 -D ${appimageContents}/${pname}.png $out/share/icons/hicolor/512x512/apps/session.png
+    substituteInPlace $out/share/applications/session.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = with lib; {
+    description = "Desktop client for Session Messenger";
+    homepage = https://getsession.org/;
+    license = licenses.gpl3;
+    #maintainers = with maintainers; [ ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef0d40f91b1d..a3c099c8232f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6450,6 +6450,8 @@ in
 
   seexpr = callPackage ../development/compilers/seexpr { };
 
+  session-desktop = callPackage ../applications/networking/instant-messengers/session-desktop { };
+
   setroot = callPackage  ../tools/X11/setroot { };
 
   setserial = callPackage ../tools/system/setserial { };
