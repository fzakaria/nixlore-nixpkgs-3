From: "jammerful" <jammerful@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiofile: Update Patch File Location
Date: Fri, 02 Feb 2018 18:14:58 +0000
Message-ID: <34535.patch.d198355ac65b@nixpkgs.nixlore.dev>
In-Reply-To: <34535@nixpkgs.nixlore.dev>
References: <34535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34535/commits/d198355ac65b9182b5a3f9b0ff94a28a4193aea5
X-GitHub-Login: jammerful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian moved git servers.
---
 pkgs/development/libraries/audiofile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/audiofile/default.nix b/pkgs/development/libraries/audiofile/default.nix
index 80aae344dcd9..182471acf4ae 100644
--- a/pkgs/development/libraries/audiofile/default.nix
+++ b/pkgs/development/libraries/audiofile/default.nix
@@ -5,7 +5,7 @@ let
   fetchDebianPatch = { name, debname, sha256 }:
     fetchpatch {
       inherit sha256 name;
-      url = "https://anonscm.debian.org/cgit/pkg-multimedia/audiofile.git/plain/debian/patches/${debname}?h=debian/0.3.6-4";
+      url = "https://salsa.debian.org/multimedia-team/audiofile/raw/debian/0.3.6-4/debian/patches/${debname}";
     };
 
 in
