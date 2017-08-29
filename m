From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swc: remove setuid from install script
Date: Tue, 29 Aug 2017 18:05:09 +0000
Message-ID: <28700.patch.9fe106c3ffc9@nixpkgs.nixlore.dev>
In-Reply-To: <28700@nixpkgs.nixlore.dev>
References: <28700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28700/commits/9fe106c3ffc9a80393a017de180f2ea75f66fe98
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/swc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/swc/default.nix b/pkgs/development/libraries/swc/default.nix
index 48e1524e36fc..bbc3aa20dd60 100644
--- a/pkgs/development/libraries/swc/default.nix
+++ b/pkgs/development/libraries/swc/default.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ wld wayland xwayland fontconfig pixman libdrm libinput libevdev libxkbcommon libxcb xcbutilwm ];
 
+  prePatch = ''
+    substituteInPlace launch/local.mk --replace 4755 755
+  '';
+
   makeFlags = "PREFIX=$(out)";
   installPhase = "PREFIX=$out make install";
 
