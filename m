From: "Jeppe Wolff Johansen" <JeppeToftlund@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] gameconf: init at v1.0.0
Date: Sat, 21 Nov 2026 12:31:52 +0000
Message-ID: <591265.patch.c85ca730a137@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/c85ca730a1377f5469b3912547a92163e2c552b4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123152.JvRLExj_dN1SYpDp6bYD0shxlcrP6TtmExX9-12XIng@z>

Gameconf is a tool for exporting and importing game configs eg. launch
options or proton version.
The goal is to make it easier to get started gaming on linux

Oops
---
 pkgs/by-name/ga/gameconf/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ga/gameconf/package.nix

diff --git a/pkgs/by-name/ga/gameconf/package.nix b/pkgs/by-name/ga/gameconf/package.nix
new file mode 100644
index 000000000000..6d6b02160a47
--- /dev/null
+++ b/pkgs/by-name/ga/gameconf/package.nix
@@ -0,0 +1,44 @@
+{
+  stdenv,
+  lib,
+  fetchFromCodeberg,
+  zig_0_16,
+}:
+let
+  zig = zig_0_16;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gameconf";
+  version = "1.0.0";
+
+  src = fetchFromCodeberg {
+    owner = "JeppeUseNixos";
+    repo = "gameconf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6K4s1dy9+kcw1SfduCsxYByK7buXa6cVDX/Xu9Dhifs=";
+  };
+
+  nativeBuildInputs = [ zig.hook ];
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    fetchAll = true;
+    hash = "sha256-Rem8TXZz/UFgqqN8D+3SeTgBc5XFdhTIwpoVy+mJHOQ=";
+  };
+
+  strictDeps = true;
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://codeberg.org/JeppeUseNixos/gameconf";
+    description = "Tool for configuring steam games";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jeppe ];
+    platforms = lib.platforms.linux;
+  };
+
+})
