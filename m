From: "Mayeu - Cast" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torbrowser: 5.5.5 -> 6.0
Date: Tue, 31 May 2016 10:05:02 +0000
Message-ID: <15854.patch.4ccc40c3404e@nixpkgs.nixlore.dev>
In-Reply-To: <15854@nixpkgs.nixlore.dev>
References: <15854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15854/commits/4ccc40c3404e3790ddfb359763d8640d0ada79f4
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tor/torbrowser.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/tor/torbrowser.nix b/pkgs/tools/security/tor/torbrowser.nix
index c8f9c3dae970..2103f9ccad91 100644
--- a/pkgs/tools/security/tor/torbrowser.nix
+++ b/pkgs/tools/security/tor/torbrowser.nix
@@ -12,13 +12,13 @@ in
 
 stdenv.mkDerivation rec {
   name = "tor-browser-${version}";
-  version = "5.5.5";
+  version = "6.0";
 
   src = fetchurl {
     url = "https://archive.torproject.org/tor-package-archive/torbrowser/${version}/tor-browser-linux${if stdenv.is64bit then "64" else "32"}-${version}_en-US.tar.xz";
     sha256 = if stdenv.is64bit then
-      "0k6v41j880fb4zdxk1v13kmizdaz5rwvi5lskdbdi68iml4p53gj" else
-      "04mqjmnxwa75yi8gmdwadkzrzikgxn08bkvr50zdm7id9fj4nkza";
+      "09ad2x079kaw8q7xdklgkiw3j779ann1dnvbjpf7mlr5f54ijf7n" else
+      "04pagchs4biw02b3wd86q1rxwsygsfagkippfsnhyykwhgy1r95m";
   };
 
   desktopItem = makeDesktopItem {
