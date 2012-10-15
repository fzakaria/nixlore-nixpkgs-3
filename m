From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] as we dereference a variable in a string, the expression needs to be recursive.
Date: Mon, 15 Oct 2012 06:52:18 +0000
Message-ID: <153.patch.8ba64338f71f@nixpkgs.nixlore.dev>
In-Reply-To: <153@nixpkgs.nixlore.dev>
References: <153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153/commits/8ba64338f71fc2f60b6c25da2b58ef9c75314290
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libshout/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libshout/default.nix b/pkgs/development/libraries/libshout/default.nix
index 45528829cc31..760b8ecce09f 100644
--- a/pkgs/development/libraries/libshout/default.nix
+++ b/pkgs/development/libraries/libshout/default.nix
@@ -3,7 +3,7 @@
 
 # need pkgconfig so that libshout installs ${out}/lib/pkgconfig/shout.pc
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
 	name = "libshout-2.3.1";
 
 	src = fetchurl {
