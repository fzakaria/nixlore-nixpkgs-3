From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams: init at 1.2.00.32451
Date: Wed, 11 Dec 2019 19:47:30 +0000
Message-ID: <75525.patch.1ded18f73d13@nixpkgs.nixlore.dev>
In-Reply-To: <75525@nixpkgs.nixlore.dev>
References: <75525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75525/commits/1ded18f73d133d68c9ab2f7a18bf4e74f072f343
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/teams/default.nix      | 75 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/teams/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
new file mode 100644
index 000000000000..b68be1d1e163
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -0,0 +1,75 @@
+{ stdenv, fetchurl, makeDesktopItem, wrapGAppsHook
+, alsaLib, atk, at-spi2-atk, at-spi2-core, cairo, cups, dbus, expat, fontconfig, freetype, libgnome-keyring
+, gdk-pixbuf, glib, gtk3, libnotify, libX11, libXcomposite, libXcursor, libXdamage, libuuid, libsecret, libxkbfile
+, libXext, libXfixes, libXi, libXrandr, libXrender, libXtst, nspr, nss, libxcb
+, pango, systemd, libXScrnSaver, libcxx, pulseaudio, dpkg, tree, autoPatchelfHook }:
+
+let
+  binaryName = "teams";
+in stdenv.mkDerivation rec {
+  pname = "teams";
+  version = "1.2.00.32451";
+
+  src = fetchurl {
+    url = "https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_${version}_amd64.deb";
+    sha256 = "1p053kg5qksr78v2h7cxia5mb9kzgfwm6n99x579vfx48kka1n18";
+  };
+
+  nativeBuildInputs = [ dpkg wrapGAppsHook autoPatchelfHook ];
+
+  unpackPhase = ''
+    dpkg -x $src .
+  '';
+
+  dontWrapGApps = true;
+
+  buildInputs = [
+    libcxx systemd pulseaudio libsecret libxkbfile libgnome-keyring
+    stdenv.cc.cc alsaLib atk at-spi2-atk at-spi2-core cairo cups dbus expat fontconfig freetype
+    gdk-pixbuf glib gtk3 libnotify libX11 libXcomposite libuuid
+    libXcursor libXdamage libXext libXfixes libXi libXrandr libXrender
+    libXtst nspr nss libxcb pango systemd libXScrnSaver
+   ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r usr/bin $out/bin
+    cp -r usr/share $out/share
+
+    #mkdir -p $out/{bin,opt/${binaryName},share/pixmaps}
+    #mv * $out/opt/${binaryName}
+
+    #chmod +x $out/opt/${binaryName}/${binaryName}
+    #patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
+    #    $out/opt/${binaryName}/${binaryName}
+
+    wrapProgram $out/share/${binaryName}/${binaryName} \
+        "''${gappsWrapperArgs[@]}" \
+        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
+
+    #ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
+    #ln -s $out/opt/${binaryName}/discord.png $out/share/pixmaps/${pname}.png
+
+    #ln -s "${desktopItem}/share/applications" $out/share/
+  '';
+
+  runtimeDependencies = [ pulseaudio ];
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = "teams";
+    icon = pname;
+    desktopName = "Teams";
+    genericName = meta.description;
+    categories = "Network;InstantMessaging;";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Unified communication and collaboration platform";
+    homepage = "https://teams.microsoft.com/start";
+    downloadPage = "https://teams.microsoft.com/downloads";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ jonringer ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a60c2dd8e1a..8b94ff2552e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2914,6 +2914,8 @@ in
 
   strawberry = libsForQt5.callPackage ../applications/audio/strawberry { };
 
+  teams = callPackage ../applications/networking/instant-messengers/teams { };
+
   tealdeer = callPackage ../tools/misc/tealdeer {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
