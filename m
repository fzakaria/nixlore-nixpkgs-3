From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] opendkim: don't enable pie hardening
Date: Tue, 09 Feb 2016 15:47:53 +0000
Message-ID: <12895.patch.97782aa79e2d@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/97782aa79e2dad52697023e189826d8b9b39723e
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opendkim/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/opendkim/default.nix b/pkgs/development/libraries/opendkim/default.nix
index 752ff6be388b..e89cd880df13 100644
--- a/pkgs/development/libraries/opendkim/default.nix
+++ b/pkgs/development/libraries/opendkim/default.nix
@@ -10,8 +10,6 @@ stdenv.mkDerivation rec {
 
   configureFlags= [ "--with-milter=${libmilter}" ];
 
-  hardeningEnable = [ "pie" ];
-
   nativeBuildInputs = [ pkgconfig makeWrapper ];
 
   buildInputs = [ libbsd openssl libmilter perl ];
