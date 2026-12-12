From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] zerocool-font: init at 1.0
Date: Sat, 12 Dec 2026 15:20:12 +0000
Message-ID: <601400.patch.51bb850e2911@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/51bb850e291114486868f7fd7ebba3311219f2b4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
Co-authored-by: Kenichi Kamiya <kachick1@gmail.com>
---
 pkgs/by-name/ze/zerocool-font/package.nix | 31 +++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ze/zerocool-font/package.nix

diff --git a/pkgs/by-name/ze/zerocool-font/package.nix b/pkgs/by-name/ze/zerocool-font/package.nix
new file mode 100644
index 000000000000..c24e8c02bad9
--- /dev/null
+++ b/pkgs/by-name/ze/zerocool-font/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "zerocool-font";
+  version = "1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://web.archive.org/web/20250619041906/https://dl.dafont.com/dl/?f=zero_cool";
+    hash = "sha256-w9RNgO+kxhoO3HxK+ESrSA6FGljDwJfxo8TIUZzlzpA=";
+    extension = "zip";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  meta = {
+    description = "Playful bold display typeface";
+    homepage = "https://ggbot.itch.io/zero-cool-font";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ gigahawk ];
+  };
+}
