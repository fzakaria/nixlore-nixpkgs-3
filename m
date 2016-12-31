From: "Brandon Dimcheff" <bdimchef-git@wieldim.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] switch to fetchFromGithub
Date: Sat, 31 Dec 2016 23:25:45 +0000
Message-ID: <21558.patch.3933717551fe@nixpkgs.nixlore.dev>
In-Reply-To: <21558@nixpkgs.nixlore.dev>
References: <21558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21558/commits/3933717551fe0a63e232c54220dcbf91699d8d8f
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/astroid/default.nix       | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
index 36d610c0efb2..31cad15296cf 100644
--- a/pkgs/applications/networking/mailreaders/astroid/default.nix
+++ b/pkgs/applications/networking/mailreaders/astroid/default.nix
@@ -1,13 +1,15 @@
-{ stdenv, fetchurl, scons, pkgconfig, gnome3, gmime, webkitgtk24x, libsass
-  , notmuch, boost, makeWrapper }:
+{ stdenv, fetchFromGitHub, scons, pkgconfig, gnome3, gmime, webkitgtk24x
+  , libsass, notmuch, boost, makeWrapper }:
 
 stdenv.mkDerivation rec {
   name = "astroid-${version}";
   version = "0.6";
 
-  src = fetchurl {
-    url = "https://github.com/astroidmail/astroid/archive/v${version}.tar.gz";
-    sha256 = "1d1ivn3vaddlz6bxcgifw4n5jaf7d8y35kk1a457gdq9n1mq87mr";
+  src = fetchFromGitHub {
+    owner = "astroidmail";
+    repo = "astroid";
+    rev = "v${version}";
+    sha256 = "0zashjmqv8ips9q8ckyhgm9hfyf01wpgs6g21cwl05q5iklc5x7r";
   };
 
   patches = [ ./propagate-environment.patch ];
