From: "Pradeep Chhetri" <pradeep.chhetri89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wuzz: 2017-02-09 -> 0.1.0
Date: Thu, 16 Feb 2017 19:32:48 +0000
Message-ID: <22880.patch.86cb8d6867ed@nixpkgs.nixlore.dev>
In-Reply-To: <22880@nixpkgs.nixlore.dev>
References: <22880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22880/commits/86cb8d6867ed41759f91703169b2779df1a5fb9c
X-GitHub-Login: pradeepchhetri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wuzz/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/wuzz/default.nix b/pkgs/tools/networking/wuzz/default.nix
index 87b962b9154e..994a6f75d549 100644
--- a/pkgs/tools/networking/wuzz/default.nix
+++ b/pkgs/tools/networking/wuzz/default.nix
@@ -2,15 +2,16 @@
 
 buildGoPackage rec {
   name = "wuzz-${version}";
-  version = "2017-02-09";
+  version = "0.1.0";
+  rev = "v${version}";
 
   goPackagePath = "https://github.com/asciimoo/wuzz";
 
   src = fetchFromGitHub {
     owner = "asciimoo";
     repo = "wuzz";
-    rev = "dd696dc6e014e08b6042a71dca600356eb3156c2";
-    sha256 = "0m7jcb6rk0cb3giz1cbfhy3h4nzjl6qrk2k6czhn9267688rznpx";
+    inherit rev;
+    sha256 = "0n55y9dmx4rsccjscvbrgiq2g1qwqxj44lg90589i55b5f7r1ljd";
   };
 
   goDeps = ./deps.nix;
