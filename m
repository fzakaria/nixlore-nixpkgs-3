From: "Christopher A. Williamson" <home@chrisaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] Add package file for rambox-pro
Date: Sun, 28 Apr 2019 16:50:21 +0000
Message-ID: <60380.patch.30f44e942d16@nixpkgs.nixlore.dev>
In-Reply-To: <60380@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380/commits/30f44e942d166f5109d1613783eba424cfffd9ba
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/rambox-pro/default.nix | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/rambox-pro/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
new file mode 100644
index 000000000000..9b6f9334914a
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
@@ -0,0 +1,46 @@
+{ autoPatchelfHook, fetchurl, makeWrapper, nodePackages.asar, nss, stdenv, xorg.libxkbfile }:
+
+rambox-pro = stdenv.mkDerivation rec {
+  name = "rambox-pro-${version}";
+  version = "1.1.2";
+
+  dontBuild = true;
+  dontStrip = true;
+
+  buildInputs = [ nss xorg.libxkbfile ];
+  nativeBuildInputs = [ autoPatchelfHook nodePackages.asar makeWrapper ];
+
+  src = fetchurl {
+    url = "https://github.com/ramboxapp/download/releases/download/v${version}/RamboxPro-${version}-linux-x64.tar.gz";
+    sha256 = "0rrfpl371hp278b02b9b6745ax29yrdfmxrmkxv6d158jzlv0dlr";
+  };
+
+  patches = [ ./remove-bash-args.patch ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/opt/RamboxPro $out/share/applications
+    asar e resources/app.asar $out/opt/RamboxPro/resources/app.asar.unpacked   
+    ln -s ${desktopItem}/share/applications/* $out/share/applications
+  '';
+
+  postFixup = ''
+    makeWrapper ${pkgs.electron}/lib/electron/.electron-wrapped $out/bin/ramboxpro \
+      --add-flags "$out/opt/RamboxPro/resources/app.asar.unpacked --without-update" \
+      --prefix PATH : ${pkgs.xdg_utils}/bin
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "rambox-pro";
+    exec = "ramboxpro";
+    type = "Application";
+    desktopName = "Rambox Pro";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Messaging and emailing app that combines common web applications into one";
+    homepage = http://rambox.pro;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ chrisaw ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
