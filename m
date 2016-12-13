From: "Tomas Hlavaty" <tom@logand.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] toxic: fix arm build
Date: Tue, 13 Dec 2016 21:39:37 +0000
Message-ID: <21130.patch.e4db40ad2374@nixpkgs.nixlore.dev>
In-Reply-To: <21130@nixpkgs.nixlore.dev>
References: <21130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21130/commits/e4db40ad2374aa28b59cd15027f5d7248e84bd1e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/toxic/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/toxic/default.nix b/pkgs/applications/networking/instant-messengers/toxic/default.nix
index 414b36b05e39..be72895b430a 100644
--- a/pkgs/applications/networking/instant-messengers/toxic/default.nix
+++ b/pkgs/applications/networking/instant-messengers/toxic/default.nix
@@ -17,9 +17,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig libconfig ];
   buildInputs = [
-    libtoxcore-dev libsodium ncurses libqrencode curl
+    libtoxcore-dev libsodium ncurses curl
   ] ++ stdenv.lib.optionals (!stdenv.isArm) [
-    openal libvpx freealut
+    openal libvpx freealut libqrencode
   ];
 
   meta = with stdenv.lib; {
