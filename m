From: "Derek Gonyeo" <derek@gonyeo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ykpers: 1.15.0 -> 1.17.2
Date: Wed, 25 Nov 2015 22:17:39 +0000
Message-ID: <11269.patch.00a919bb7d5a@nixpkgs.nixlore.dev>
In-Reply-To: <11269@nixpkgs.nixlore.dev>
References: <11269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11269/commits/00a919bb7d5afea39b70953631d569a28b04853d
X-GitHub-Login: cgonyeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version bump was required to work with my yubikey 4 nano.
---
 pkgs/applications/misc/ykpers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/ykpers/default.nix b/pkgs/applications/misc/ykpers/default.nix
index e7bfa8ded50e..53d260fdc75e 100644
--- a/pkgs/applications/misc/ykpers/default.nix
+++ b/pkgs/applications/misc/ykpers/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec
 {
-  version = "1.15.0";
+  version = "1.17.2";
   name = "ykpers-${version}";
 
   src = fetchurl
   {
     url = "http://opensource.yubico.com/yubikey-personalization/releases/${name}.tar.gz";
-    sha256 = "1n4s8kk31q5zh2rm7sj9qmv86yl8ibimdnpvk9ny391a88qlypyd";
+    sha256 = "1z6ybpdhl74phwzg2lhxhipqf7xnfhg52dykkzb3fbx21m0i4jkh";
   };
 
   buildInputs = [pkgconfig libusb1 libyubikey];
