From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustplayer: 1.1.2-unstable-2024-07-14 -> 1.1.4-unstable-2026-06-02
Date: Sat, 26 Dec 2026 13:29:38 +0000
Message-ID: <607637.patch.39effddea8bd@nixpkgs.nixlore.dev>
In-Reply-To: <607637@nixpkgs.nixlore.dev>
References: <607637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607637/commits/39effddea8bdb7e823fd3245bfa51f7fc9c899f6
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226132938.CeKILExEP1tKtLxkz8iB4LkwFGmvVVPbIOGMSUCXSfw@z>

---
 pkgs/by-name/ru/rustplayer/dynamic-lib.patch | 13 -------------
 pkgs/by-name/ru/rustplayer/package.nix       | 18 +++++++++---------
 2 files changed, 9 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/ru/rustplayer/dynamic-lib.patch

diff --git a/pkgs/by-name/ru/rustplayer/dynamic-lib.patch b/pkgs/by-name/ru/rustplayer/dynamic-lib.patch
deleted file mode 100644
index fabb9f1630d7..000000000000
--- a/pkgs/by-name/ru/rustplayer/dynamic-lib.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/thirdparty/ffmpeg-decoder-rs/Cargo.toml b/thirdparty/ffmpeg-decoder-rs/Cargo.toml
-index 9db9ac9..4546253 100644
---- a/thirdparty/ffmpeg-decoder-rs/Cargo.toml
-+++ b/thirdparty/ffmpeg-decoder-rs/Cargo.toml
-@@ -20,7 +20,7 @@ default = []
- rodio_source = ['rodio']
- 
- [dependencies]
--ffmpeg-sys-next = { git="https://github.com/KetaDotCC/rust-ffmpeg-sys.git", branch="master", default-features=false, features=["avcodec", "avformat", "swresample", "static"] }
-+ffmpeg-sys-next = { git="https://github.com/KetaDotCC/rust-ffmpeg-sys.git", branch="master", default-features=false, features=["avcodec", "avformat", "swresample"] }
- 
- thiserror = "1.0"
- log = "0.4"
diff --git a/pkgs/by-name/ru/rustplayer/package.nix b/pkgs/by-name/ru/rustplayer/package.nix
index 254c5511f965..9058097104cd 100644
--- a/pkgs/by-name/ru/rustplayer/package.nix
+++ b/pkgs/by-name/ru/rustplayer/package.nix
@@ -10,21 +10,21 @@
 
 rustPlatform.buildRustPackage {
   pname = "rustplayer";
-  version = "1.1.2-unstable-2024-07-14";
+  version = "1.1.2-unstable-2026-06-02";
 
   src = fetchFromGitHub {
+    fetchSubmodules = true;
     owner = "Kingtous";
     repo = "RustPlayer";
-    rev = "29a16f01912bc3e92008c7ae2f9569c8d7250bd3";
-    hash = "sha256-+36dLp54rfNK0lSSTG5+J6y51NUtBhtwfhD7L23J5aY=";
+    rev = "c7012fb0671cc2755d739a52942f66e3ac3bb438";
+    hash = "sha256-Ul1e/aLsEsTBPM3SVUcWcPwy62W4mnjXpllVOXIVEwA=";
   };
 
-  # This patch is from the source
-  patches = [
-    ./dynamic-lib.patch
-  ];
-
-  cargoHash = "sha256-cfr5q44SzJ5iYm8cu/3+RkoPaoUklmOV/UbSdZZbu38=";
+  postPatch = ''
+    substituteInPlace thirdparty/ffmpeg-decoder-rs/Cargo.toml \
+      --replace-fail ', "static", "build"]' ']'
+  ''; 
+  cargoHash = "sha256-Z/bIPcsy97PvabSckNHfJcY96ZlLxi72OMTtFctF/eE=";
 
   nativeBuildInputs = [
     pkg-config
