From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] openra: add tests
Date: Sun, 08 May 2016 20:42:37 +0000
Message-ID: <15308.patch.20a0e782b595@nixpkgs.nixlore.dev>
In-Reply-To: <15308@nixpkgs.nixlore.dev>
References: <15308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15308/commits/20a0e782b595ef64fc6bd5a629beccb97a2e1b74
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openra/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
index f718babf6b2e..f805030aa92b 100644
--- a/pkgs/games/openra/default.nix
+++ b/pkgs/games/openra/default.nix
@@ -99,6 +99,11 @@ in stdenv.mkDerivation rec {
 
   buildFlags = [ "DEBUG=false" "default" "man-page" ];
 
+  doCheck = true;
+
+  #TODO: check
+  checkTarget = "nunit test";
+
   installTargets = [ "install" "install-linux-icons" "install-linux-desktop" "install-linux-appdata" "install-linux-mime" "install-man-page" ];
 
   postInstall = with stdenv.lib; let
