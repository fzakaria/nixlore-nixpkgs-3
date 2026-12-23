From: "Bryan Bakonyi" <rezadoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uzura-font: init at 1.00
Date: Wed, 23 Dec 2026 02:52:17 +0000
Message-ID: <606250.patch.422c1f6d2ea4@nixpkgs.nixlore.dev>
In-Reply-To: <606250@nixpkgs.nixlore.dev>
References: <606250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606250/commits/422c1f6d2ea4f4f06a1322efaf33c178debc5718
X-GitHub-Login: rezadoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (Claude Opus 5.6)
---
 pkgs/by-name/uz/uzura-font/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/uz/uzura-font/package.nix

diff --git a/pkgs/by-name/uz/uzura-font/package.nix b/pkgs/by-name/uz/uzura-font/package.nix
new file mode 100644
index 000000000000..20b5496ba476
--- /dev/null
+++ b/pkgs/by-name/uz/uzura-font/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "uzura-font";
+  version = "1.00";
+
+  src = fetchzip {
+    url = "https://azukifont.com/font/uzurafont${
+      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
+    }.zip";
+    stripRoot = false;
+    hash = "sha256-LWsK8dviTylgj/suv4YCagJhMn5IMJw0un6w5yvgL68=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  meta = {
+    description = "Rounded handwriting-style Japanese font";
+    homepage = "https://azukifont.com/font/uzura.html";
+    # Free to use, but redistribution and modification are prohibited:
+    # https://azukifont.com/kiyaku.html
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ rezadoz ];
+  };
+})
