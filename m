From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mupdf: prefer xz tarball, save some bandwidth :)
Date: Thu, 09 May 2019 17:28:06 +0000
Message-ID: <61196.patch.e6a7b7f0d572@nixpkgs.nixlore.dev>
In-Reply-To: <61196@nixpkgs.nixlore.dev>
References: <61196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61196/commits/e6a7b7f0d572c992577fbb8006f5d698c56df89d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mupdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index 22f7de632c4f..31259a7b6a37 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -18,8 +18,8 @@ in stdenv.mkDerivation rec {
   name = "mupdf-${version}";
 
   src = fetchurl {
-    url = "https://mupdf.com/downloads/archive/${name}-source.tar.gz";
-    sha256 = "0wflzx1v66lfdn0cvlw1mnlb3ghc2m8np25pg0c2s6fww0z7grlz";
+    url = "https://mupdf.com/downloads/archive/${name}-source.tar.xz";
+    sha256 = "0kmcz3ivxmqmks8vg50ri1zar18q5svk829z0g1kj08lgz7kcl2n";
   };
 
   patches =
