From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hdf4: cmake -> nativeBuildInputs
Date: Mon, 04 Mar 2019 16:09:26 +0000
Message-ID: <56830.patch.4fc8288fd667@nixpkgs.nixlore.dev>
In-Reply-To: <56830@nixpkgs.nixlore.dev>
References: <56830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56830/commits/4fc8288fd667e81dee943e200df1535ac8f513c6
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf4/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
index ef3839f67de9..19d612a51b38 100644
--- a/pkgs/tools/misc/hdf4/default.nix
+++ b/pkgs/tools/misc/hdf4/default.nix
@@ -31,8 +31,9 @@ stdenv.mkDerivation rec {
     (getPatch "reproducible-builds.patch" "02j639w26xkxpxx3pdhbi18ywz8w3qmjpqjb83n47gq29y4g13hc")
   ];
 
+  nativeBuildInputs = [ cmake ];
+
   buildInputs = [
-    cmake
     libjpeg
     szip
     zlib
