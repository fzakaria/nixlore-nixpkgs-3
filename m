From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] comment
Date: Wed, 17 Jan 2018 06:13:35 +0000
Message-ID: <33970.patch.ee86aceb12e8@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970/commits/ee86aceb12e8fe9f1688121c197f4fa0e45003ea
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libprocess-cpp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libprocess-cpp/default.nix b/pkgs/development/libraries/libprocess-cpp/default.nix
index f19050d7b67b..c1ea557a8052 100644
--- a/pkgs/development/libraries/libprocess-cpp/default.nix
+++ b/pkgs/development/libraries/libprocess-cpp/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkgconfig ];
   buildInputs = [  boost libproperties-cpp ];
   #sourceRoot = ".";
+
+  # Tests fail when built, so disable them:
   patchPhase = ''
     truncate -s 0 tests/CMakeLists.txt
   '';
