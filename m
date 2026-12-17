From: "r0chd" <oskarrochowiak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libudev-nihil: init at 0.2.0
Date: Thu, 17 Dec 2026 15:30:38 +0000
Message-ID: <603817.patch.70f1061265b6@nixpkgs.nixlore.dev>
In-Reply-To: <603817@nixpkgs.nixlore.dev>
References: <603817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603817/commits/70f1061265b683fe6cf591a102e8aba3107ddb43
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217153038.aqnKoOA5RrzMbgb5e_3Y4laXlCuEKZtFznWC0TciIbI@z>

---
 pkgs/by-name/li/libudev-nihil/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/li/libudev-nihil/package.nix

diff --git a/pkgs/by-name/li/libudev-nihil/package.nix b/pkgs/by-name/li/libudev-nihil/package.nix
new file mode 100644
index 000000000000..7125c152eb0b
--- /dev/null
+++ b/pkgs/by-name/li/libudev-nihil/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  zig_0_17,
+  hwdata,
+  fetchFromTangled,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "libudev-nihil";
+  version = "0.2.0";
+
+  src = fetchFromTangled {
+    did = "did:plc:zs5aqbtp2n5ei2pbdqrq5ot6";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/M2qHOrxK+1inEO+5t8oqSoZtIFYUj76dntpx4M0xEM=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ zig_0_17.hook ];
+
+  zigBuildFlags = [
+    "-Dusb-ids-path=${hwdata}/share/hwdata/usb.ids"
+  ];
+
+  meta = {
+    description = "Feature rich, daemonless replacement for libudev";
+    homepage = "https://tangled.org/r0chd.pl/libudev-nihil";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.r0chd ];
+    pkgConfigModules = [ "libudev" ];
+    platforms = lib.platforms.linux;
+  };
+})
