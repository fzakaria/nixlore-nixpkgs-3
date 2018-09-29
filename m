From: "Russell O'Connor" <roconnor@theorem.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoin: 0.15.0.1 -> 0.15.2 Fixes DoS vulnerability CVE-2018-17144.
Date: Sat, 29 Sep 2018 16:23:17 +0000
Message-ID: <47528.patch.d47ecce42fc5@nixpkgs.nixlore.dev>
In-Reply-To: <47528@nixpkgs.nixlore.dev>
References: <47528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47528/commits/d47ecce42fc5d861051122f1892c7221af5087c6
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/bitcoin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/altcoins/bitcoin.nix b/pkgs/applications/altcoins/bitcoin.nix
index 23c9ffe3a09c..90e843529663 100644
--- a/pkgs/applications/altcoins/bitcoin.nix
+++ b/pkgs/applications/altcoins/bitcoin.nix
@@ -5,11 +5,11 @@
 with stdenv.lib;
 stdenv.mkDerivation rec{
   name = "bitcoin" + (toString (optional (!withGui) "d")) + "-" + version;
-  version = "0.15.0.1";
+  version = "0.15.2";
 
   src = fetchurl {
     url = "https://bitcoin.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz";
-    sha256 = "16si3skhm6jhw1pkniv2b9y1kkdhjmhj392palphir0qc1srwzmm";
+    sha256 = "0lbbvzf8v1665kjqqsc7prjqswmhyr56fgyckm2q5fix6ya2vgx1";
   };
 
   nativeBuildInputs = [ pkgconfig autoreconfHook ];
