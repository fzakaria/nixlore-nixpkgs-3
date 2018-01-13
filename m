From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutegram: Build with qt59
Date: Sat, 13 Jan 2018 04:35:50 +0000
Message-ID: <33823.patch.6bb9ce81e2fc@nixpkgs.nixlore.dev>
In-Reply-To: <33823@nixpkgs.nixlore.dev>
References: <33823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33823/commits/6bb9ce81e2fc28d8871c5a170581e83168c4c002
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71668f56bc46..878f181746d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14448,7 +14448,7 @@ with pkgs;
   cutecom = libsForQt5.callPackage ../tools/misc/cutecom { };
 
   cutegram =
-    let callpkg = libsForQt56.callPackage;
+    let callpkg = libsForQt5.callPackage;
     in callpkg ../applications/networking/instant-messengers/telegram/cutegram rec {
       libqtelegram-aseman-edition = callpkg ../applications/networking/instant-messengers/telegram/libqtelegram-aseman-edition { };
       telegram-qml = callpkg ../applications/networking/instant-messengers/telegram/telegram-qml {
