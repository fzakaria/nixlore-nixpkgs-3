From: "Guilherme Monteiro" <169391283+guicybercode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kphotoalbum: fix build with Qt 6.12
Date: Sat, 19 Dec 2026 16:03:51 +0000
Message-ID: <604715.patch.79adfb029983@nixpkgs.nixlore.dev>
In-Reply-To: <604715@nixpkgs.nixlore.dev>
References: <604715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604715/commits/79adfb029983154c48c531e60dcbbed64817de9d
X-GitHub-Login: guicybercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kp/kphotoalbum/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/kp/kphotoalbum/package.nix b/pkgs/by-name/kp/kphotoalbum/package.nix
index 42903e2a05e7..0364839fbf9e 100644
--- a/pkgs/by-name/kp/kphotoalbum/package.nix
+++ b/pkgs/by-name/kp/kphotoalbum/package.nix
@@ -18,6 +18,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fznB/B2VriB+Wt6ZxrPrNoJP45AuK1vV4ONpAHYwUlY=";
   };
 
+  # Fix wrong bit shifts when computing MINIMUM_QT6_VERSION_HEX for
+  # QT_DISABLE_DEPRECATED_BEFORE: QT_VERSION_CHECK uses (major << 16 | minor << 8 | patch),
+  # whereas upstream shifted by 24 and 16 (yielding 0x6060000 instead of 0x60600),
+  # disabling Q_ENUMS in Qt 6.12+ and breaking compilation against Phonon headers.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        '"''${MINIMUM_QT6_VERSION_MAJOR} << 24 | ''${MINIMUM_QT6_VERSION_MINOR} << 16 | ''${MINIMUM_QT6_VERSION_PATCH}"' \
+        '"''${MINIMUM_QT6_VERSION_MAJOR} << 16 | ''${MINIMUM_QT6_VERSION_MINOR} << 8 | ''${MINIMUM_QT6_VERSION_PATCH}"'
+  '';
+
   env.LANG = "C.UTF-8";
 
   buildInputs = [
