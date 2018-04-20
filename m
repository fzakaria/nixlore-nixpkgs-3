From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libjpeg_original: fix hash
Date: Fri, 20 Apr 2018 04:19:07 +0000
Message-ID: <39181.patch.d38b7ea44550@nixpkgs.nixlore.dev>
In-Reply-To: <39181@nixpkgs.nixlore.dev>
References: <39181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39181/commits/d38b7ea445507e2fc1e25a6ed1d12871696d41af
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A file named .directory with contents

[URL properties]
IconSize=0

was deleted from the src archive.
---
 pkgs/development/libraries/libjpeg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libjpeg/default.nix b/pkgs/development/libraries/libjpeg/default.nix
index 636699609f1c..96dbd463370b 100644
--- a/pkgs/development/libraries/libjpeg/default.nix
+++ b/pkgs/development/libraries/libjpeg/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = http://www.ijg.org/files/jpegsrc.v9c.tar.gz;
-    sha256 = "1m3a137r7m14wd92a03qdvp4jfazc0657nzry7rqzs2p1xhkyfhz";
+    sha256 = "08kixcf3a7s9x91174abjnk1xbvj4v8crdc73zi4k9h3jfbm00k5";
   };
 
   configureFlags = optional static "--enable-static --disable-shared";
