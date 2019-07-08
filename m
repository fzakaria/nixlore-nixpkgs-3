From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Using --bindir oprion instead of chroot
Date: Mon, 08 Jul 2019 15:19:33 +0000
Message-ID: <64448.patch.e4cf94c1fbbc@nixpkgs.nixlore.dev>
In-Reply-To: <64448@nixpkgs.nixlore.dev>
References: <64448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64448/commits/e4cf94c1fbbc61005519abcbc6dd14d9adaccb44
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firejail.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 66bd229ce6a3..a26fd0dbcbb3 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -22,7 +22,6 @@ let
   };
 
 in {
-  disabledModules=[<nixpkgs/nixos/modules/programs/firejail.nix>];
   options.programs.firejail = {
     enable = mkEnableOption "firejail";
 
