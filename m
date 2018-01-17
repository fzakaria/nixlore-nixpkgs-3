From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] parallel
Date: Wed, 17 Jan 2018 06:13:34 +0000
Message-ID: <33970.patch.983da18a65af@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/983da18a65afe17ee3ce4a0eed1ad1c84ff81449
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libprocess-cpp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libprocess-cpp/default.nix b/pkgs/development/libraries/libprocess-cpp/default.nix
index 331a16092611..f19050d7b67b 100644
--- a/pkgs/development/libraries/libprocess-cpp/default.nix
+++ b/pkgs/development/libraries/libprocess-cpp/default.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
   patchPhase = ''
     truncate -s 0 tests/CMakeLists.txt
   '';
+
+  enableParallelBuilding = true;
+
   meta = with stdenv.lib; {
     homepage = http://dbus-cplusplus.sourceforge.net;
     description = "C++ API for D-BUS";
