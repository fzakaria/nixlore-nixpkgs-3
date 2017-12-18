From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fixup! libva, libva-utils and vaapiIntel: split into v1 and v2
Date: Mon, 18 Dec 2017 08:08:26 +0000
Message-ID: <32796.patch.e7de2d87523c@nixpkgs.nixlore.dev>
In-Reply-To: <32796@nixpkgs.nixlore.dev>
References: <32796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32796/commits/e7de2d87523c4fce2be29ccad566ffb87ff4b6bb
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libva-utils/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libva-utils/default.nix b/pkgs/development/libraries/libva-utils/default.nix
index a2d5b2e2c6f3..b0f745139d16 100644
--- a/pkgs/development/libraries/libva-utils/default.nix
+++ b/pkgs/development/libraries/libva-utils/default.nix
@@ -11,7 +11,7 @@ let
       owner  = "01org";
       repo   = "libva-utils";
       rev    = version;
-      sha256 = "02n51cvp8bzzjk4fargwvgh7z71y8spg24hqgaawbp3p3ahh7xxi";
+      inherit sha256;
     };
 
     nativeBuildInputs = [ autoreconfHook pkgconfig ];
@@ -30,7 +30,6 @@ let
   };
 
 in {
-  # libva-utils 1.8.3 requires libva 2.0.0+
-  libva-utils_1 = generic "0pxd9v783p9zh8a9zyi6kaknsbjd4s6lxcyaqqlrbkn1n4yq96ai" libva_2;
+  libva-utils_1 = generic "0pxd9v783p9zh8a9zyi6kaknsbjd4s6lxcyaqqlrbkn1n4yq96ai" libva_1;
   libva-utils_2 = generic "02n51cvp8bzzjk4fargwvgh7z71y8spg24hqgaawbp3p3ahh7xxi" libva_2;
 }
