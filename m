From: "nawal husnoo" <nawal@husnoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] copy gatttool for bluez
Date: Sun, 26 Feb 2017 16:46:49 +0000
Message-ID: <23220.patch.0a8ac2952513@nixpkgs.nixlore.dev>
In-Reply-To: <23220@nixpkgs.nixlore.dev>
References: <23220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23220/commits/0a8ac2952513085fac58762d37e36d09936cd74b
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bluez/bluez5_28.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/bluez/bluez5_28.nix b/pkgs/os-specific/linux/bluez/bluez5_28.nix
index 8cd5e064e1ea..ec302dead4ea 100644
--- a/pkgs/os-specific/linux/bluez/bluez5_28.nix
+++ b/pkgs/os-specific/linux/bluez/bluez5_28.nix
@@ -51,6 +51,7 @@ in stdenv.mkDerivation rec {
   # FIXME: Move these into a separate package to prevent Bluez from
   # depending on Python etc.
   postInstall = ''
+    cp ./attrib/gatttool $out/bin/gatttool
     mkdir $out/test
     cp -a test $out
     pushd $out/test
