From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ms-sys: Fix cross-compilation
Date: Sun, 07 Jan 2018 19:12:37 +0000
Message-ID: <33577.patch.6f8cb301a99a@nixpkgs.nixlore.dev>
In-Reply-To: <33577@nixpkgs.nixlore.dev>
References: <33577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33577/commits/6f8cb301a99a309276de0d7dad0b35806c6ad939
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ms-sys/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ms-sys/default.nix b/pkgs/tools/misc/ms-sys/default.nix
index 744e5d99ef5e..3b7f3019998c 100644
--- a/pkgs/tools/misc/ms-sys/default.nix
+++ b/pkgs/tools/misc/ms-sys/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation rec {
   name = "ms-sys-${version}";
   version = "2.5.3";
- 
+
   src = fetchurl {
     url = "mirror://sourceforge/ms-sys/${name}.tar.gz";
     sha256 = "0mijf82cbji4laip6hiy3l5ka5mzq5sivjvyv7wxnc2fd3v7hgp0";
   };
 
-  buildInputs = [ gettext ];
+  nativeBuildInputs = [ gettext ];
 
   enableParallelBuilding = true;
 
