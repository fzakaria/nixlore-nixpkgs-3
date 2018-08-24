From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] remove useless propagatedBuildInputs
Date: Fri, 24 Aug 2018 12:33:08 +0000
Message-ID: <45580.patch.3eb25eca6a82@nixpkgs.nixlore.dev>
In-Reply-To: <45580@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580/commits/3eb25eca6a82fd44bb52fc46fabdac50f224d8d7
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mbrola/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/mbrola/default.nix b/pkgs/applications/misc/mbrola/default.nix
index d0994d7e676f..a29cbc9a1085 100644
--- a/pkgs/applications/misc/mbrola/default.nix
+++ b/pkgs/applications/misc/mbrola/default.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation rec {
 
 	buildInputs = [ unzip ];
 	nativeBuildInputs = [ patchelf makeWrapper gcc_multi ];
-	propagatedBuildInputs = [ bash ];
 	
 	postUnpack = ''
 
