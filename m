From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dbus: symlink lib/*/include
Date: Thu, 14 Apr 2016 00:59:58 +0000
Message-ID: <14676.patch.fa6514660c5c@nixpkgs.nixlore.dev>
In-Reply-To: <14676@nixpkgs.nixlore.dev>
References: <14676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14676/commits/fa6514660c5c9779fadebd5d63adc6d81db8712d
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dbus/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index 83635d9739f1..9d2a7e18a8f3 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -67,6 +67,7 @@ self =  stdenv.mkDerivation {
     postFixup = ''
       moveToOutput bin/dbus-launch "$lib"
       ln -s "$lib/bin/dbus-launch" "$out/bin/"
+      ln -s "$lib/lib/dbus-1.0" "$dev/lib"
     '';
 
     passthru = {
