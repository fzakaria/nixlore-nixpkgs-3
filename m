From: "Ryan Orendorff" <orendorff@magneticinsight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] barrier: add openssl runtime dependency
Date: Wed, 11 Dec 2019 10:50:10 +0000
Message-ID: <75490.patch.76dce0f4a9ce@nixpkgs.nixlore.dev>
In-Reply-To: <75490@nixpkgs.nixlore.dev>
References: <75490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75490/commits/76dce0f4a9ce87ae886616e44837aaef1fb11277
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The barrier GUI creates an SSL certificate at runtime using OpenSSL. We add
openssl to the path to enable this feature.
---
 pkgs/applications/misc/barrier/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
index d8325e19e266..a4a41dda1325 100644
--- a/pkgs/applications/misc/barrier/default.nix
+++ b/pkgs/applications/misc/barrier/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, cmake, curl, xorg, avahi, qtbase, mkDerivation,
-  avahiWithLibdnssdCompat ? avahi.override { withLibdnssdCompat = true; }
+  openssl, avahiWithLibdnssdCompat ? avahi.override { withLibdnssdCompat = true; }
 }:
 
 mkDerivation rec {
@@ -19,6 +19,10 @@ mkDerivation rec {
     substituteInPlace "$out/share/applications/barrier.desktop" --replace "Exec=barrier" "Exec=$out/bin/barrier"
   '';
 
+  qtWrapperArgs = [
+    ''--prefix PATH : ${stdenv.lib.makeBinPath [ openssl ]}''
+  ];
+
   meta = {
     description = "Open-source KVM software";
     longDescription = ''
