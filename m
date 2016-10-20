From: "Kai Harries" <kai.harries@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupg: amend fix-libusb-include-path.patch
Date: Thu, 20 Oct 2016 20:17:22 +0000
Message-ID: <19734.patch.2383ad58994b@nixpkgs.nixlore.dev>
In-Reply-To: <19734@nixpkgs.nixlore.dev>
References: <19734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19734/commits/2383ad58994b7a5984f85f3b5ef174b05001db9a
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/fix-libusb-include-path.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gnupg/fix-libusb-include-path.patch b/pkgs/tools/security/gnupg/fix-libusb-include-path.patch
index 3221a527ad46..18c4f1107388 100644
--- a/pkgs/tools/security/gnupg/fix-libusb-include-path.patch
+++ b/pkgs/tools/security/gnupg/fix-libusb-include-path.patch
@@ -5,7 +5,7 @@
  $as_echo_n "checking libusb include dir... " >&6; }
     usb_incdir_found="no"
 -   for _incdir in "" "/usr/include/libusb-1.0" "/usr/local/include/libusb-1.0"; do
-+   for _incdir in "" "/usr/include/libusb-1.0" "/usr/local/include/libusb-1.0" "$($PKG_CONFIG --variable=includedir libusb-1.0)/libusb-1.0"; do
++   for _incdir in "$($PKG_CONFIG --variable=includedir libusb-1.0)/libusb-1.0"; do
       _libusb_save_cppflags=$CPPFLAGS
       if test -n "${_incdir}"; then
         CPPFLAGS="-I${_incdir} ${CPPFLAGS}"
