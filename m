From: "Aaron Lindsay" <aerialx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] fixup! mspdebug: init at 0.25
Date: Tue, 26 Mar 2019 04:53:37 +0000
Message-ID: <58330.patch.6bfdee810735@nixpkgs.nixlore.dev>
In-Reply-To: <58330@nixpkgs.nixlore.dev>
References: <58330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58330/commits/6bfdee81073572950922ce491b5b9be261fc8848
X-GitHub-Login: AerialX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/msp430/mspdebug.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/misc/msp430/mspdebug.nix b/pkgs/development/misc/msp430/mspdebug.nix
index a39dd4cfc046..0456c8eae769 100644
--- a/pkgs/development/misc/msp430/mspdebug.nix
+++ b/pkgs/development/misc/msp430/mspdebug.nix
@@ -11,11 +11,9 @@ in stdenv.mkDerivation {
     sha256 = "0prgwb5vx6fd4bj12ss1bbb6axj2kjyriyjxqrzd58s5jyyy8d3c";
   };
 
-  buildInputs = [ readline libusb ];
-  makeFlags = [
-    "PREFIX=$(out)"
-    "INSTALL=install"
-  ] ++ (if readline == null then ["WITHOUT_READLINE=1"] else []);
+  buildInputs = [ libusb readline ];
+  makeFlags = [ "PREFIX=$(out)" "INSTALL=install" ] ++
+    (if readline == null then [ "WITHOUT_READLINE=1" ] else []);
 
   meta = with stdenv.lib; {
     description = "A free programmer, debugger, and gdb proxy for MSP430 MCUs";
