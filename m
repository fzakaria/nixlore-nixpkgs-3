From: "Jorge and Stefan" <info@bitcoinprivacy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoin: 0.13.0 -> 0.13.1
Date: Thu, 03 Nov 2016 20:06:04 +0000
Message-ID: <20136.patch.6ad9704d916c@nixpkgs.nixlore.dev>
In-Reply-To: <20136@nixpkgs.nixlore.dev>
References: <20136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20136/commits/6ad9704d916c26c673feddb263d979452f57167b
X-GitHub-Login: stefanwouldgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/bitcoin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/altcoins/bitcoin.nix b/pkgs/applications/altcoins/bitcoin.nix
index 40d82914bf75..c6490cf67df5 100644
--- a/pkgs/applications/altcoins/bitcoin.nix
+++ b/pkgs/applications/altcoins/bitcoin.nix
@@ -6,14 +6,14 @@ with stdenv.lib;
 stdenv.mkDerivation rec{
 
   name = "bitcoin" + (toString (optional (!withGui) "d")) + "-" + version;
-  core_version = "0.13.0";
+  core_version = "0.13.1";
   version = core_version;
 
   src = fetchurl {
     urls = [ "https://bitcoin.org/bin/bitcoin-core-${core_version}/bitcoin-${version}.tar.gz"
              "mirror://sourceforge/bitcoin/Bitcoin/bitcoin-${core_version}/bitcoin-${version}.tar.gz"
            ];
-    sha256 = "0c7d7049689bb17f4256f1e5ec20777f42acef61814d434b38e6c17091161cda";
+    sha256 = "d8edbd797ff1c8266113e54d851a85def46ab82389abe7d7bd0d2827e74cecd7";
   };
 
   buildInputs = [ pkgconfig autoreconfHook openssl db48 boost zlib
