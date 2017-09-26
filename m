From: "Stefan Siegl" <stefan.siegl@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kea: fix path to pg_config
Date: Tue, 26 Sep 2017 10:52:28 +0000
Message-ID: <29800.patch.086c636eb7f8@nixpkgs.nixlore.dev>
In-Reply-To: <29800@nixpkgs.nixlore.dev>
References: <29800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29800/commits/086c636eb7f894a55f752b6164dac4a87d8bcee9
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

refs commit b0280f598e4b3f6ebf33ad2115734e4735df443a
---
 pkgs/tools/networking/kea/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/kea/default.nix b/pkgs/tools/networking/kea/default.nix
index e1829bcaf7d8..cd4c45121692 100644
--- a/pkgs/tools/networking/kea/default.nix
+++ b/pkgs/tools/networking/kea/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--localstatedir=/var"
     "--with-botan-config=${botan}/bin/botan-config-1.10"
-    "--with-dhcp-pgsql=${postgresql}/bin/pg_config"
+    "--with-dhcp-pgsql=${postgresql.dev}/bin/pg_config"
     "--with-dhcp-mysql=${mysql.client.dev}/bin/mysql_config"
   ];
 
