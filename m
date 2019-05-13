From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] ghostscript: no parallel, arch.h generation dep?
Date: Mon, 13 May 2019 20:51:08 +0000
Message-ID: <61469.patch.7fe8f59b2c05@nixpkgs.nixlore.dev>
In-Reply-To: <61469@nixpkgs.nixlore.dev>
References: <61469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61469/commits/7fe8f59b2c05161ff592a28f34a2259fa10ece14
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/ghostscript/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index ae3fdad8b18c..ce40401ebad0 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -55,7 +55,8 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "man" "doc" ];
 
-  enableParallelBuilding = true;
+  # arch.h generation
+  # enableParallelBuilding = true;
 
   nativeBuildInputs = [ pkgconfig autoconf ];
   buildInputs =
