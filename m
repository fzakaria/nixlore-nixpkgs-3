From: "vipinus" <37501804+vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naver-whale: init at 5.41.429.7-1
Date: Wed, 16 Dec 2026 12:17:18 +0000
Message-ID: <603174.patch.8a132f387c0b@nixpkgs.nixlore.dev>
In-Reply-To: <603174@nixpkgs.nixlore.dev>
References: <603174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603174/commits/8a132f387c0b26ca6e3ba7589e136cfc13adaeaa
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naver-whale/package.nix | 115 ++++++++++++++++++++++++
 1 file changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/na/naver-whale/package.nix

diff --git a/pkgs/by-name/na/naver-whale/package.nix b/pkgs/by-name/na/naver-whale/package.nix
new file mode 100644
index 000000000000..d752076dfd5b
--- /dev/null
+++ b/pkgs/by-name/na/naver-whale/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  dpkg,
+  buildFHSEnv,
+}:
+let
+  version = "5.41.429.7-1";
+
+  unwrapped = stdenvNoCC.mkDerivation {
+    pname = "naver-whale-unwrapped";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://repo.whale.naver.com/stable/deb/pool/main/n/naver-whale-stable/naver-whale-stable_${version}_amd64.deb";
+      hash = "sha256-OE8zTgIqgJazGWH4QE4jr7y5QcJ+yRAuUUKCr1RVVt4=";
+    };
+
+    nativeBuildInputs = [ dpkg ];
+
+    dontConfigure = true;
+    dontBuild = true;
+    dontFixup = true; # vendor binaries kept as they are
+
+    # whale-sandbox is setuid in the deb; the build sandbox can't set that, so unpack without modes
+    # (Chromium then uses its user-namespace sandbox, which works inside the FHS env).
+    unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-owner --no-same-permissions";
+
+    installPhase = ''
+      mkdir -p $out
+      cp -r opt $out/opt
+      [ -d usr/share ] && cp -r usr/share $out/share || mkdir -p $out/share
+    '';
+  };
+in
+buildFHSEnv {
+  name = "naver-whale";
+  runScript = "/opt/naver/whale/naver-whale";
+
+  targetPkgs =
+    p: with p; [
+      glib
+      gtk3
+      gtk4
+      pango
+      cairo
+      gdk-pixbuf
+      atk
+      at-spi2-atk
+      at-spi2-core
+      harfbuzz
+      nss
+      nspr
+      expat
+      dbus
+      cups
+      alsa-lib
+      libpulseaudio
+      systemdLibs
+      libdrm
+      mesa
+      libgbm
+      libGL
+      vulkan-loader
+      libva
+      libxkbcommon
+      fontconfig
+      freetype
+      zlib
+      stdenv.cc.cc.lib
+      util-linux
+      libxshmfence
+      libx11
+      libxcomposite
+      libxdamage
+      libxext
+      libxfixes
+      libxrandr
+      libxcb
+      libxcursor
+      libxi
+      libxrender
+      libxtst
+      xdg-utils
+      coreutils
+      bash
+    ];
+
+  extraBuildCommands = ''
+    mkdir -p $out/opt
+    ln -s ${unwrapped}/opt/naver $out/opt/naver
+  '';
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    for f in ${unwrapped}/share/applications/*.desktop; do
+      install -Dm444 "$f" $out/share/applications/$(basename "$f")
+      sed -i -E 's|^Exec=[^ ]+|Exec=naver-whale|' $out/share/applications/$(basename "$f")
+    done
+    for s in 16 24 32 48 64 128 256; do
+      i=${unwrapped}/opt/naver/whale/product_logo_$s.png
+      [ -f $i ] && install -Dm444 $i $out/share/icons/hicolor/''${s}x''${s}/apps/naver-whale.png
+    done
+  '';
+
+  meta = {
+    description = "Naver Whale web browser";
+    homepage = "https://whale.naver.com/";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "naver-whale";
+  };
+}
