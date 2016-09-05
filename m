From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: set troff command correctly
Date: Mon, 05 Sep 2016 23:02:26 +0000
Message-ID: <18333.patch.6f7498b1c859@nixpkgs.nixlore.dev>
In-Reply-To: <18333@nixpkgs.nixlore.dev>
References: <18333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18333/commits/6f7498b1c859cc42dd312b58273d213c63f50784
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ram Kromberg <ramkromberg@mail.com>
---
 pkgs/tools/misc/man-db/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index 21ce52894861..9724278b6087 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ libpipeline db groff ];
+  troff="${groff}/bin/groff";
 
   configureFlags = [
     "--disable-setuid"
