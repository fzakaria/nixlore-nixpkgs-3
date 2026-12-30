From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] capsimage: init at 5.21
Date: Wed, 30 Dec 2026 12:45:13 +0000
Message-ID: <609413.patch.d8bc68896262@nixpkgs.nixlore.dev>
In-Reply-To: <609413@nixpkgs.nixlore.dev>
References: <609413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609413/commits/d8bc68896262583406b16392d632dc0e6b854051
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ca/capsimage/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ca/capsimage/package.nix

diff --git a/pkgs/by-name/ca/capsimage/package.nix b/pkgs/by-name/ca/capsimage/package.nix
new file mode 100644
index 000000000000..5867136bf19a
--- /dev/null
+++ b/pkgs/by-name/ca/capsimage/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "capsimage";
+  version = "5.21";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://www.kryoflux.com/download/spsdeclib_${finalAttrs.version}_source.zip";
+    hash = "sha256-AGwsngFV6TgsDVDf3RCz50P6cmWeyA5bkDEpqwsBvNs=";
+  };
+
+  # MSVC keyword that breaks programs including the headers with GCC
+  postPatch = ''
+    substituteInPlace LibIPF/Caps{Lib,FDC}.h --replace-fail "__cdecl " ""
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  postInstall = ''
+    # included by CapsLibAll.h, but not installed by upstream
+    install -Dm644 ../Core/CommonTypes.h -t $out/include/CAPSImage
+
+    # has to be included in all copies
+    install -Dm644 ../LICENCE.txt -t $out/share/licenses/capsimage
+  ''
+  # emulators look for the lowercase name, which upstream installs outside of lib
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    mv $out/libcapsimage.so $out/lib
+  '';
+
+  meta = {
+    description = "SPS Decoder Library for IPF and CT Raw floppy disk images";
+    homepage = "https://www.kryoflux.com/?page=download";
+    # only non-commercial use and distribution are allowed
+    license = lib.licenses.unfreeRedistributable;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ iedame ];
+  };
+})
