From: "xeni" <xeni@koeln.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] schildi-revenge: 26.11.22->26.12.18
Date: Mon, 21 Dec 2026 16:19:40 +0000
Message-ID: <605602.patch.dfcbe57c8377@nixpkgs.nixlore.dev>
In-Reply-To: <605602@nixpkgs.nixlore.dev>
References: <605602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605602/commits/dfcbe57c8377ffe647ddfd893f3d75cbb0b10b14
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d95bfede8e72eab193f5c13899372707a9eb9c19)
---
 pkgs/by-name/sc/schildi-revenge/deps.json   | 79 +++++++++++++++------
 pkgs/by-name/sc/schildi-revenge/package.nix |  8 +--
 2 files changed, 63 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/sc/schildi-revenge/deps.json b/pkgs/by-name/sc/schildi-revenge/deps.json
index 000f03f2099e..70318104609a 100644
--- a/pkgs/by-name/sc/schildi-revenge/deps.json
+++ b/pkgs/by-name/sc/schildi-revenge/deps.json
@@ -2448,10 +2448,6 @@
   "com/google/protobuf#protobuf-parent/4.33.6": {
    "pom": "sha256-jIBUwnp0ZtkWePDh3Q4HtPkznVps45q++Y02bMGhnVk="
   },
-  "com/googlecode/htmlcompressor#htmlcompressor/1.5.2": {
-   "jar": "sha256-psxeXeBb7nQgj9MHj8H66uVPdK1wzlbqX0k2TFbSw4M=",
-   "pom": "sha256-rmmOFrwcgawzZd0SaTETtZAB1Yf83mGBKJytHBhPTs0="
-  },
   "com/googlecode/juniversalchardet#juniversalchardet/1.0.3": {
    "jar": "sha256-dXv+kGGTuLZR553CbNZ9a1XQdwos37A4FZFQT3edSnY=",
    "pom": "sha256-eEY5mzXHzWQqmzoADD4tYtBOs3pFR7aTPMixi8wvCGs="
@@ -3347,6 +3343,15 @@
    "jar": "sha256-ew8ZckCCy/y8ZuWr6iubySzwih6hHhkZM+1DgB6zzQU=",
    "pom": "sha256-yUkPZVEyMo3yz7z990P1P8ORbWwdEENxdabKbjpndxw="
   },
+  "org/jetbrains#markdown-jvm/0.7.18": {
+   "jar": "sha256-Bafwil7LAPwdvlAm5pXIQAmHKaaqec//om4v+yp4nqE=",
+   "module": "sha256-jjcvsWi2f+hW100WelCamgNa/dtqaL+tSuBG2i3XFCY=",
+   "pom": "sha256-1cBzMsmzk4O5BVPo/73yzjEY8Nk5MTrWvIYGOdUK4S0="
+  },
+  "org/jetbrains#markdown/0.7.18": {
+   "module": "sha256-hJKR16Rl6ao4d0XrYqWPJBV0Dlf8sCkZraCGMuIUJbE=",
+   "pom": "sha256-kdYdUezdWMeGMjaXCZzoiM2Q1m4eZQbJ1VORDhsU5sg="
+  },
   "org/jetbrains/androidx/lifecycle#lifecycle-common-jvm/2.11.0": {
    "jar": "sha256-UKgm7w0b0n/zhOTdnRR70fNDzHjQRPezKn7Gzps/0ro=",
    "module": "sha256-vW8mg1YkONPYwvyLpuI96VmJNoaet8X60wvJxoOEcaE=",
@@ -4947,22 +4952,56 @@
   }
  },
  "https://www.jitpack.io/com/github/beeper": {
-  "matrix-messageformat-compose#messageformat-android/e456ae11238598a5bb72642b7f91f5e2057954de": {
-   "module": "sha256-kncPibt40WbRdBQLcuug3i6Ah5lb0b5FequzeYwh924=",
-   "pom": "sha256-pDEMyntDV5ElMXwjYEUFiZ8wZNgkVQyoguDLpE+Zmvw="
-  },
-  "matrix-messageformat-compose#messageformat-jvm/e456ae11238598a5bb72642b7f91f5e2057954de": {
-   "jar": "sha256-hGXPZejsYG5VooOjkztP9YX0DGzKLnOyulwfJNVDf4g=",
-   "module": "sha256-mZcSAYr9uUY3HbCqWHY0FBtP7NRb+7XH7iWK0IqxqVI=",
-   "pom": "sha256-ZphNT6UFuwLk0lfIewTYxVd+bKyvwWp3speH6drTEXA="
-  },
-  "matrix-messageformat-compose#messageformat/e456ae11238598a5bb72642b7f91f5e2057954de": {
-   "jar": "sha256-swtSuuU+MpS8OiDuKQqxIvX8j/5M1+maux3D93XE8j0=",
-   "module": "sha256-YhqBw1Gap5X1mijZ4NUVR/pzpUIO52lS+YRt2W9+uMc=",
-   "pom": "sha256-OvUHovo59WMZiqgf6qIonqcHCK0Dtgq43awH6y0MRP0="
-  },
-  "matrix-messageformat-compose/messageformat-android/e456ae11238598a5bb72642b7f91f5e2057954de/messageformat-android-e456ae11238598a5bb72642b7f91f5e2057954de": {
-   "aar": "sha256-ObWC1cjkzen29VWmXaOW/D873WgH8cHDKJ2+xNZ44aY="
+  "matrix-messageformat-compose#composer-android/ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "module": "sha256-H3uRgUO43tNC7QgLNt39r0WpquaZEoulU2TOF6HcTgI=",
+   "pom": "sha256-4qNGUAhCYttyDYQ7i7v8tguRAUM8CORwFXP71o7UUJ0="
+  },
+  "matrix-messageformat-compose#composer-jvm/ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "jar": "sha256-ceAsMMG+2bzOYo+GmWL/+jHXmQdWHZMeIiC4yuORXSY=",
+   "module": "sha256-GsTKSeKix4eFH/JLwjhfF7FTN60QBFEZgyhme63QSTM=",
+   "pom": "sha256-uE5f5GZhtI6iSo2kDNzDa6RzdJLp5wmrdWlRI+XA/Zk="
+  },
+  "matrix-messageformat-compose#composer/ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "jar": "sha256-3L6mD+tQqEw5BKzLvChPSvm3tjrojpFGj3EU8UQ7Mnk=",
+   "module": "sha256-TqKOfeqzZCEJmvjd5CYakYW+d7FoTs+oI6J4c1Uup40=",
+   "pom": "sha256-WBKpLwLG46ZCs+/FO7XkhO3YgHJE70y7h/KYlko+j4U="
+  },
+  "matrix-messageformat-compose#markdown-android/ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "module": "sha256-ZiejBRMp7CyldGfElhvjCprzxpvmPZLURXNUTjuYLhM=",
+   "pom": "sha256-Mh/s1+SVRFMu/hJIR7w2KBdxkOV1BbBnxGCIDDpgn14="
+  },
+  "matrix-messageformat-compose#markdown-jvm/ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "jar": "sha256-sBzsOczqV7KgzBegq1hBwjFW3QOneXVPDTuy75LDtjk=",
+   "module": "sha256-w73FQceyRPS3Z6Mt5G3Zwn1zfZPRAswZbEYuOQTg4eQ=",
+   "pom": "sha256-E7qPjTn+VlQulxRScetFUxbMBJZsR8+LkDOZAsdDCVs="
+  },
+  "matrix-messageformat-compose#markdown/ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "jar": "sha256-U0O9odA9fiJQR5zmBZP+DUaiYT+Y9xUn7y7olKnwDyc=",
+   "module": "sha256-L/lfTYtYac9MFEq8V8/lTfYI9pupaGSx+eHs+jSnNzw=",
+   "pom": "sha256-ac+O9IVpXcKCmkiDtu6f14rTDn1kC6U11Fpsikux27U="
+  },
+  "matrix-messageformat-compose#messageformat-android/ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "module": "sha256-huCk62UEbmRoku+paIcGCbL6ZyhTPkN4SrEA0MrnQf0=",
+   "pom": "sha256-qjRJOu0ttBId6wA6ts6XjKBVPLpXnoX/MGVXRa2kqMM="
+  },
+  "matrix-messageformat-compose#messageformat-jvm/ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "jar": "sha256-EklTMM3YMbTpW34d8cA50ywPTj14vVWLBjv32HKZjQU=",
+   "module": "sha256-tIzrXLVXMXpHUHfKH9mHRtGE43y0xStliDF5qBRjNTY=",
+   "pom": "sha256-eenKTXgcXW7S7d3FbAMKyXM41xAKENmXpA8JRezgODA="
+  },
+  "matrix-messageformat-compose#messageformat/ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "jar": "sha256-N3QipXspWuVg/PZd13/kPEuCZUJzj5QOy2f3MfzBg0Q=",
+   "module": "sha256-SvIbXgAHNVD2rgIPiec3D5y3VyfpHAp/UXRNwYMnd0k=",
+   "pom": "sha256-+jS/NLnopPXDsg+qOh4nledtDZuMfBdtnzGGYEHIQd4="
+  },
+  "matrix-messageformat-compose/composer-android/ac08480bcb93f151ac607d2d08d343ee802f47a0/composer-android-ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "aar": "sha256-aefiJTQY7NncHh8rdpU4z/GieGm1JDW/E8NyZeax0i0="
+  },
+  "matrix-messageformat-compose/markdown-android/ac08480bcb93f151ac607d2d08d343ee802f47a0/markdown-android-ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "aar": "sha256-Go6JaH3ZfAkxcfThKZjHQsmKLTqL/8SUb1+bQrRvVs8="
+  },
+  "matrix-messageformat-compose/messageformat-android/ac08480bcb93f151ac607d2d08d343ee802f47a0/messageformat-android-ac08480bcb93f151ac607d2d08d343ee802f47a0": {
+   "aar": "sha256-atzYrjeVHFpdiItiukubPObf6WRf3oJrZNez/5dbdMQ="
   }
  }
 }
diff --git a/pkgs/by-name/sc/schildi-revenge/package.nix b/pkgs/by-name/sc/schildi-revenge/package.nix
index 6d22735705a3..856548e89d80 100644
--- a/pkgs/by-name/sc/schildi-revenge/package.nix
+++ b/pkgs/by-name/sc/schildi-revenge/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation (
       cargoRoot = "./matrix-rust-sdk";
       cargoDeps = rustPlatform.fetchCargoVendor {
         inherit (f2) src cargoRoot;
-        hash = "sha256-26N8ll2Bla+Gs/ON9kEeBRJKpnhvse0uI2UexyEGrtQ=";
+        hash = "sha256-y/9Uo36v4NUknZnizrYYGrbYxHZdUG5wFhp6QChExt8=";
       };
       inherit env;
 
@@ -164,7 +164,7 @@ stdenv.mkDerivation (
   in
   {
     pname = "schildi-revenge";
-    version = "26.11.22";
+    version = "26.12.18";
 
     __structuredAttrs = true;
 
@@ -172,7 +172,7 @@ stdenv.mkDerivation (
       owner = "SchildiChat";
       repo = "schildi-revenge";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-DwGGrlviLr5Sw0MY0zW3d0tqHxUZ58Pi529dHwLDGZ0=";
+      hash = "sha256-j9303YeXR+VD8dL50h0DbFZM5JmdygbInqIIGRvZvFc=";
       fetchSubmodules = true;
     };
     inherit env;
@@ -220,7 +220,7 @@ stdenv.mkDerivation (
     meta = {
       description = "Matrix client for desktop written in Kotlin and using the Matrix Rust SDK";
       mainProgram = "schildichat-revenge";
-      platforms = lib.platforms.linux;
+      platforms = [ "x86_64-linux" ];
       license = lib.licenses.gpl3Only;
       homepage = "https://schildi.chat/revenge";
       sourceProvenance = with lib.sourceTypes; [
