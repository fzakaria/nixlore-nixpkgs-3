From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] konversation: make sure breeze-icons is in buildInputs
Date: Wed, 18 Sep 2019 05:12:10 +0000
Message-ID: <69010.patch.70e019015fc8@nixpkgs.nixlore.dev>
In-Reply-To: <69010@nixpkgs.nixlore.dev>
References: <69010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69010/commits/70e019015fc8a26898dde7bb29eea31cbb19d809
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/konversation/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/irc/konversation/default.nix b/pkgs/applications/networking/irc/konversation/default.nix
index 6a58241b89aa..8f3e308b0ade 100644
--- a/pkgs/applications/networking/irc/konversation/default.nix
+++ b/pkgs/applications/networking/irc/konversation/default.nix
@@ -1,5 +1,6 @@
 { mkDerivation
 , lib
+, breeze-icons
 , fetchurl
 , fetchpatch
 , extra-cmake-modules
@@ -48,6 +49,7 @@ in mkDerivation rec {
   ];
 
   buildInputs = [
+    breeze-icons
     kbookmarks
     karchive
     kconfig
