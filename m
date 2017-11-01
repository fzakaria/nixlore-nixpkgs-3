From: "Evan Wallace" <mankarse.git@alethrea.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] utox: Fixed test configuration Moved 'check' to nativeBuildInputs, as it is only used by the tests
Date: Wed, 01 Nov 2017 06:24:57 +0000
Message-ID: <31072.patch.5826097522a2@nixpkgs.nixlore.dev>
In-Reply-To: <31072@nixpkgs.nixlore.dev>
References: <31072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31072/commits/5826097522a22d8e1db72441aac26d68bf31966d
X-GitHub-Login: Mankarse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/utox/default.nix          | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/utox/default.nix b/pkgs/applications/networking/instant-messengers/utox/default.nix
index 7506949f153a..9c4d88761b87 100644
--- a/pkgs/applications/networking/instant-messengers/utox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/utox/default.nix
@@ -16,11 +16,11 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libtoxcore dbus libvpx libX11 openal freetype
     libv4l libXrender fontconfig libXext libXft filter-audio
-    libsodium libopus check
+    libsodium libopus
   ];
 
   nativeBuildInputs = [
-    cmake git pkgconfig
+    cmake git pkgconfig check
   ];
 
   cmakeFlags = [
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
 
   doCheck = false;
 
+  checkTarget = "test";
+
   meta = with stdenv.lib; {
     description = "Lightweight Tox client";
     homepage = https://github.com/uTox/uTox;
