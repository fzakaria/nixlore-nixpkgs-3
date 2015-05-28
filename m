From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] opencv3: unbreak build (set "-DWITH_IPP=OFF")
Date: Thu, 28 May 2015 18:01:58 +0000
Message-ID: <8043.patch.c228f1b55992@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/c228f1b559925e7e53092321b1929bb72dbc5e7c
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenCV tries to download IPP itself at build time. That doesn't work
well with nix.

(cherry picked from commit fe85ba58061356aff60ac6d6d1f8adf4a20361b2)
---
 pkgs/development/libraries/opencv/3.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
index eae31df47964..eed77b9113a4 100644
--- a/pkgs/development/libraries/opencv/3.x.nix
+++ b/pkgs/development/libraries/opencv/3.x.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkgconfig ];
 
+  # TODO: Pre-download IPP so that OpenCV doesn't try to download it itself
+  # (which fails).
+  cmakeFlags = [ "-DWITH_IPP=OFF" ];
+
   enableParallelBuilding = true;
 
   meta = {
