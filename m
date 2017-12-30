From: "lassulus" <lassulus@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitlbee-steam: 2015-09-10 -> 1.4.2
Date: Sat, 30 Dec 2017 19:12:18 +0000
Message-ID: <33211.patch.20718e06b863@nixpkgs.nixlore.dev>
In-Reply-To: <33211@nixpkgs.nixlore.dev>
References: <33211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33211/commits/20718e06b863347209596b0690ebfaddc2d91cec
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/bitlbee-steam/default.nix         | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-steam/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-steam/default.nix
index fd05948864c0..1477d0674642 100644
--- a/pkgs/applications/networking/instant-messengers/bitlbee-steam/default.nix
+++ b/pkgs/applications/networking/instant-messengers/bitlbee-steam/default.nix
@@ -2,13 +2,14 @@
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
-  name = "bitlbee-steam-2015-09-10";
+  version = "1.4.2";
+  name = "bitlbee-steam-${version}";
 
   src = fetchFromGitHub {
-    rev = "011375b2d3c67c15d51ca203de0ecaab3b4b7587";
-    owner = "jgeboski";
+    rev = "v${version}";
+    owner = "bitlbee";
     repo = "bitlbee-steam";
-    sha256 = "1m91x3208z9zxppz998i6060alcalfly9ix9jxismj45xyp6mdx7";
+    sha256 = "121r92mgwv445wwxzh35n19fs5k81ihr0j19k256ia5502b1xxaq";
   };
 
   nativeBuildInputs = [ pkgconfig ];
