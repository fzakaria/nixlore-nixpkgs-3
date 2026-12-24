From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] soundfont-fluid-musescore: init at 2.2
Date: Thu, 24 Dec 2026 03:00:51 +0000
Message-ID: <606757.patch.8b6238f333f8@nixpkgs.nixlore.dev>
In-Reply-To: <606757@nixpkgs.nixlore.dev>
References: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757/commits/8b6238f333f824881500ce5347b6ae13be24f11f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224030051._2MXAnhsmRIoCe4_d00RDXgWxcHQZSFwN8g3hJhivvc@z>

---
 .../so/soundfont-fluid-musescore/package.nix  | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/so/soundfont-fluid-musescore/package.nix

diff --git a/pkgs/by-name/so/soundfont-fluid-musescore/package.nix b/pkgs/by-name/so/soundfont-fluid-musescore/package.nix
new file mode 100644
index 000000000000..f5f1bf66f0e5
--- /dev/null
+++ b/pkgs/by-name/so/soundfont-fluid-musescore/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchurl,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "soundfont-fluid-musescore";
+  version = "2.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://ftp.osuosl.org/pub/musescore/soundfont/fluid-soundfont.tar.gz";
+    hash = "sha256-yBV2nkTYbxUHuUamxIyZfH9lBpmuoexLEbpm40FcJrk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 "FluidR3 GM2-2.SF2" $out/share/soundfonts/FluidR3_GM2-2.sf2
+    ln -s FluidR3_GM2-2.sf2 $out/share/soundfonts/FluidR3_GM.sf2
+    install -Dm444 -t $out/share/doc/soundfont-fluid-musescore Changelog.txt
+
+    runHook postInstall
+  '';
+
+  sourceRoot = ".";
+
+  meta = {
+    description = "FluidR3 GM soundfont with MuseScore's extended violin range";
+    homepage = "https://musescore.org/en/node/8027";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.all;
+  };
+}
