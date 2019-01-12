From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qt5.qtwebengine: don't propagate cups dependency
Date: Sat, 12 Jan 2019 14:51:30 +0000
Message-ID: <53848.patch.ecbb9d36394f@nixpkgs.nixlore.dev>
In-Reply-To: <53848@nixpkgs.nixlore.dev>
References: <53848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53848/commits/ecbb9d36394ff094f2e5e566af4a1b7627f2f295
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 7c9a9c53805f..8184f0251530 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -206,12 +206,13 @@ EOF
     Quartz
     Cocoa
 
-    cups
     openbsm
     libunwind
   ]);
 
   buildInputs = optionals stdenv.isDarwin (with darwin; [
+    cups
+
     # For sandbox.h include
     (runCommand "MacOS_SDK_sandbox.h" {} ''
       install -Dm444 "${lib.getDev darwin.apple_sdk.sdk}"/include/sandbox.h "$out"/include/sandbox.h
