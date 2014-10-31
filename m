From: "Calvin Beck" <hobbes@ualberta.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Must ignore tests -- they require a connected Arduino running a special program.
Date: Fri, 31 Oct 2014 04:12:56 +0000
Message-ID: <4743.patch.f27936a86b41@nixpkgs.nixlore.dev>
In-Reply-To: <4743@nixpkgs.nixlore.dev>
References: <4743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4743/commits/f27936a86b41ecc0d1301974252f4825fb058054
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/serialport/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/serialport/default.nix b/pkgs/development/libraries/haskell/serialport/default.nix
index 65582007ff07..f00e25e6d588 100644
--- a/pkgs/development/libraries/haskell/serialport/default.nix
+++ b/pkgs/development/libraries/haskell/serialport/default.nix
@@ -7,6 +7,7 @@ cabal.mkDerivation (self: {
   version = "0.4.7";
   sha256 = "1z2drw7ighyws72wqms015n5hy0zxbrphdca7ldn34pz28122z07";
   testDepends = [ HUnit ];
+  doCheck = false; # Test requires a connected Arduino...
   meta = {
     homepage = "https://github.com/jputcu/serialport";
     description = "Cross platform serial port library";
