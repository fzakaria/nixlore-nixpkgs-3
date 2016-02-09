From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] opendkim: enable PIE hardening
Date: Tue, 09 Feb 2016 15:47:32 +0000
Message-ID: <12895.patch.6473000edd8c@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/6473000edd8cda46bf891827b56999ab80e3478d
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opendkim/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/opendkim/default.nix b/pkgs/development/libraries/opendkim/default.nix
index e89cd880df13..752ff6be388b 100644
--- a/pkgs/development/libraries/opendkim/default.nix
+++ b/pkgs/development/libraries/opendkim/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
 
   configureFlags= [ "--with-milter=${libmilter}" ];
 
+  hardeningEnable = [ "pie" ];
+
   nativeBuildInputs = [ pkgconfig makeWrapper ];
 
   buildInputs = [ libbsd openssl libmilter perl ];
