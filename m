From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] alsa-oss: split version from name
Date: Tue, 19 Mar 2019 21:09:28 +0000
Message-ID: <57918.patch.fae2dc74a68b@nixpkgs.nixlore.dev>
In-Reply-To: <57918@nixpkgs.nixlore.dev>
References: <57918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57918/commits/fae2dc74a68b98674a9441b972c7c5991ecdf4b8
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-oss/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/alsa-oss/default.nix b/pkgs/os-specific/linux/alsa-oss/default.nix
index 8fd93f588344..3ca783e5686e 100644
--- a/pkgs/os-specific/linux/alsa-oss/default.nix
+++ b/pkgs/os-specific/linux/alsa-oss/default.nix
@@ -1,7 +1,8 @@
 {stdenv, fetchurl, alsaLib, gettext, ncurses, libsamplerate}:
 
 stdenv.mkDerivation rec {
-  name = "alsa-oss-1.1.8";
+  name = "alsa-oss-${version}";
+  version = "1.1.8";
 
   src = fetchurl {
     url = "mirror://alsa/oss-lib/${name}.tar.bz2";
