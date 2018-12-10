From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] electron-cash: doesn't need QtWebKit
Date: Mon, 10 Dec 2018 21:28:03 +0000
Message-ID: <51846.patch.ae8797777ab7@nixpkgs.nixlore.dev>
In-Reply-To: <51846@nixpkgs.nixlore.dev>
References: <51846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51846/commits/ae8797777ab7b15512ce2d7b586cf22cde23696a
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue:
https://github.com/Electron-Cash/Electron-Cash/pull/1078
---
 pkgs/applications/misc/electron-cash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
index 3ba6dfd2da06..fff67b0add62 100644
--- a/pkgs/applications/misc/electron-cash/default.nix
+++ b/pkgs/applications/misc/electron-cash/default.nix
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
     pbkdf2
     pyaes
     pycrypto
-    pyqt5_with_qtwebkit # TODO: qtwebkit not needed?
+    pyqt5
     pysocks
     qrcode
     requests
