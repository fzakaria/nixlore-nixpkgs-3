From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] anbox: reorder build inputs
Date: Wed, 17 Jan 2018 06:13:31 +0000
Message-ID: <33970.patch.361b23a0024f@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/361b23a0024f8c3152d6852f8a2d0c8c356bada8
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/anbox/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
index 70ef2a4be3f0..b1da31500309 100644
--- a/pkgs/applications/virtualization/anbox/default.nix
+++ b/pkgs/applications/virtualization/anbox/default.nix
@@ -46,11 +46,11 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ cmake pkgconfig ];
   buildInputs = [
-    dbus dbus.lib dbus-cpp gmock gtest boost
-    libcap mesa glib SDL2 SDL2_image
-    protobuf protobufc lxc libdrm
-    libpthreadstubs libXdmcp libXdamage
-    python2 libproperties-cpp glm
+    boost dbus dbus.lib dbus-cpp glib glm gmock gtest
+    libcap libdrm libproperties-cpp libpthreadstubs libXdamage libXdmcp lxc
+    mesa protobuf protobufc
+    python2
+    SDL2 SDL2_image
   ];
 
   patchPhase = ''
