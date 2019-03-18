From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gxi: init at 0.5.5
Date: Mon, 18 Mar 2019 20:22:04 +0000
Message-ID: <57878.patch.bca0370ac117@nixpkgs.nixlore.dev>
In-Reply-To: <57878@nixpkgs.nixlore.dev>
References: <57878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57878/commits/bca0370ac117f34c0501a75f12778a6c2a7f434d
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/gxi/default.nix | 34 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  3 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/editors/gxi/default.nix

diff --git a/pkgs/applications/editors/gxi/default.nix b/pkgs/applications/editors/gxi/default.nix
new file mode 100644
index 000000000000..8d3c9d4c482d
--- /dev/null
+++ b/pkgs/applications/editors/gxi/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, desktop-file-utils, gettext,
+  meson, ninja, pkgconfig, rustc, cargo, wrapGAppsHook,
+  cairo, glib, gtk3-x11, pango
+}:
+
+stdenv.mkDerivation rec {
+  name = "gxi-${version}";
+  version = "0.5.5";
+
+  src = fetchurl {
+    url = "https://github.com/Cogitri/gxi/releases/download/v${version}/gxi-${version}.tar.xz";
+    sha256 = "00h7a4qa60b0aljw1vr9pqk1i6g7yjhg9ysgjrsw70w6cfsl39hv";
+  };
+
+  nativeBuildInputs = [
+    meson ninja rustc cargo pkgconfig
+    gettext desktop-file-utils wrapGAppsHook
+  ];
+  buildInputs = [ stdenv cairo glib gtk3-x11 pango ];
+
+  enableParallelBuilding = true;
+
+  preConfigure = ''
+    export DESTDIR=/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "GTK frontend for the xi text editor, written in Rust";
+    homepage = https://gxi.cogitri.dev;
+    license = licenses.mit;
+    maintainers = [ maintainers.jansol ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 839d22137b4f..cf21e56ee3a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3177,6 +3177,9 @@ in
   };
 
   gx = callPackage ../tools/package-management/gx { };
+
+  gxi = callPackage ../applications/editors/gxi { };
+
   gx-go = callPackage ../tools/package-management/gx/go { };
 
   efitools = callPackage ../tools/security/efitools { };
