From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] boost: allow undefined symbols in shared libraries
Date: Fri, 01 Apr 2016 22:06:10 +0000
Message-ID: <14379.patch.ffe7bb0ad31e@nixpkgs.nixlore.dev>
In-Reply-To: <14379@nixpkgs.nixlore.dev>
References: <14379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14379/commits/ffe7bb0ad31edb2f0352aff895dc2cf4537cd4e8
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index b28668e7b301..38ef3d5fc91c 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -160,6 +160,9 @@ stdenv.mkDerivation {
 
   outputs = [ "out" "dev" "lib" ];
 
+  # Used during building; results seem fine.
+  NIX_ENFORCE_NO_SHLIB_UNDEFINED = false;
+
   crossAttrs = rec {
     buildInputs = [ expat.crossDrv zlib.crossDrv bzip2.crossDrv ];
     # all buildInputs set previously fell into propagatedBuildInputs, as usual, so we have to
