From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud: 16.0.8 -> 16.0.9
Date: Sun, 15 Mar 2020 23:35:47 +0000
Message-ID: <82697.patch.311c3fdcbef4@nixpkgs.nixlore.dev>
In-Reply-To: <82697@nixpkgs.nixlore.dev>
References: <82697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82697/commits/311c3fdcbef493ff3f6586e07e2b79df936580d4
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

includes fix for nC-SA-2020-015.

See https://github.com/nextcloud/server/issues/19976, the SA currently
has a typo - adressed in
https://github.com/nextcloud/security-advisories/pull/21.
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 1e7bfc7835db..9472bd3475ed 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "nextcloud";
-  version = "16.0.8";
+  version = "16.0.9";
 
   src = fetchurl {
     url = "https://download.nextcloud.com/server/releases/${pname}-${version}.tar.bz2";
-    sha256 = "0c5z46936pxsmh5isgj5d8pcj1sy9hcqdi55awz5axs7h5cvabr5";
+    sha256 = "0ds9awn4fqjizf4pz35aa9rg1pf3mrghbbp2wyyzb73zk0n10dg1";
   };
 
   installPhase = ''
