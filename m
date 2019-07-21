From: "Tim Otten" <totten@civicrm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mysql80: Remove unnecessary "enableParallelBuilding"
Date: Sun, 21 Jul 2019 12:32:12 +0000
Message-ID: <65221.patch.6f417e0ff4b2@nixpkgs.nixlore.dev>
In-Reply-To: <65221@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221/commits/6f417e0ff4b2df33bc0762e6884a5786751355d9
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/nixpkgs/pull/65221#discussion_r310383948
---
 pkgs/servers/sql/mysql/8.0.x.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
index bed906548d8c..0a64c00c224c 100644
--- a/pkgs/servers/sql/mysql/8.0.x.nix
+++ b/pkgs/servers/sql/mysql/8.0.x.nix
@@ -29,8 +29,6 @@ self = stdenv.mkDerivation rec {
   buildInputs = [ boost libedit libevent lz4 ncurses openssl pkgconfig protobuf readline zlib ]
      ++ stdenv.lib.optionals stdenv.isDarwin [ perl cctools CoreServices developer_cmds ];
 
-  enableParallelBuilding = true;
-
   outputs = [ "out" "static" ];
 
   cmakeFlags = [
