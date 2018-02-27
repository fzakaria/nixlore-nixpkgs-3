From: "Ivan Sorokin" <vanyacpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] a52dec: add -fPIC to CFLAGS
Date: Tue, 27 Feb 2018 19:17:11 +0000
Message-ID: <35895.patch.616e482740b5@nixpkgs.nixlore.dev>
In-Reply-To: <35895@nixpkgs.nixlore.dev>
References: <35895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35895/commits/616e482740b57a22cf57cc9e17a3f3c8b0aa2f2d
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without -fPIC gst-plugins.ugly fails to compile. The problem
is that a52dec builds a static library. This library is then used
to create a gstreamer-plugin .so. The linking fails if a52dec is
compiled without -fPIC.

This problem manifests itself only when hardening is disabled.
As when hardening is enabled -fPIC is added automatically.
---
 pkgs/development/libraries/a52dec/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/a52dec/default.nix b/pkgs/development/libraries/a52dec/default.nix
index d8a56a3d28ed..18f16598365f 100644
--- a/pkgs/development/libraries/a52dec/default.nix
+++ b/pkgs/development/libraries/a52dec/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
     ./A03-automake.patch
   ];
 
+  CFLAGS = "-fPIC";
+
   meta = {
     description = "ATSC A/52 stream decoder";
     homepage = http://liba52.sourceforge.net/;
