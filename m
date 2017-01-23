From: "Andrew Cann" <shum@canndrew.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] trezord: minor fixes
Date: Mon, 23 Jan 2017 12:39:56 +0000
Message-ID: <22054.patch.5e1b580118e4@nixpkgs.nixlore.dev>
In-Reply-To: <22054@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054/commits/5e1b580118e45b8ea6223e7242ffbbeed0518c33
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Use fetchFromGitHub
* Add maintainers
---
 pkgs/servers/trezord/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
index f405e7534d17..529f9ee698c3 100644
--- a/pkgs/servers/trezord/default.nix
+++ b/pkgs/servers/trezord/default.nix
@@ -9,8 +9,9 @@ in
 stdenv.mkDerivation rec {
   name = "trezord-${version}";
 
-  src = fetchgit {
-    url    = "https://github.com/trezor/trezord";
+  src = fetchFromGitHub {
+    owner  = "trezor";
+    repo   = "trezord";
     rev    = "refs/tags/v${version}";
     sha256 = "1606j5cfngryk4q21yiga1zvc3zpx4q8vqn6ljrvr679hpvlwni4";
   };
@@ -19,7 +20,7 @@ stdenv.mkDerivation rec {
     description = "TREZOR Bridge daemon for TREZOR bitcoin hardware wallet";
     homepage = https://mytrezor.com;
     license = licenses.gpl3;
-    maintainers = [];
+    maintainers = with stdenv.lib.maintainers; [ canndrew jb55 ];
     platforms = platforms.linux;
   };
 
