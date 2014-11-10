From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removed duplicate
Date: Mon, 10 Nov 2014 23:16:24 +0000
Message-ID: <4927.patch.9bb60c9e2013@nixpkgs.nixlore.dev>
In-Reply-To: <4927@nixpkgs.nixlore.dev>
References: <4927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4927/commits/9bb60c9e20132f7dc7dc69f8bfdf76eabf0a4662
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/androidndk.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/androidndk.nix b/pkgs/development/mobile/androidenv/androidndk.nix
index 649fc0be0868..e24d6cefc3fa 100644
--- a/pkgs/development/mobile/androidenv/androidndk.nix
+++ b/pkgs/development/mobile/androidenv/androidndk.nix
@@ -13,10 +13,6 @@ stdenv.mkDerivation rec {
       url = "http://dl.google.com/android/ndk/${name}-linux-x86_64.bin";
       sha256 = "126rqzkmf8xz1hqdziwx81yln17hpivs2j45rxhzdr45iw9b758c";
     }
-    else if stdenv.system == "x86_64-linux" then fetchurl {
-      url = "http://dl.google.com/android/ndk/${name}-linux-x86_64.bin";
-      sha256 = "126rqzkmf8xz1hqdziwx81yln17hpivs2j45rxhzdr45iw9b758c";
-    }
     else throw "platform ${stdenv.system} not supported!";
 
   phases = "installPhase";
