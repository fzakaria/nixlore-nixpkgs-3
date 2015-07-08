From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] ntopng: add extra download URL
Date: Wed, 08 Jul 2015 16:15:51 +0000
Message-ID: <8708.patch.c2aadb38a7b7@nixpkgs.nixlore.dev>
In-Reply-To: <8708@nixpkgs.nixlore.dev>
References: <8708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8708/commits/c2aadb38a7b7b29b29135cef80b1c4c8b2b15c89
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems upstream have moved the ntopng-1.2.1.tgz into an "old/"
subdirectory.
---
 pkgs/tools/networking/ntopng/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
index 1a2bac79e1fd..ddb6a7bec36d 100644
--- a/pkgs/tools/networking/ntopng/default.nix
+++ b/pkgs/tools/networking/ntopng/default.nix
@@ -10,7 +10,10 @@ stdenv.mkDerivation rec {
   name = "ntopng-1.2.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/ntop/ntopng/${name}.tgz";
+    urls = [
+      "mirror://sourceforge/project/ntop/ntopng/old/${name}.tgz"
+      "mirror://sourceforge/project/ntop/ntopng/${name}.tgz"
+    ];
     sha256 = "1db83cd1v4ivl8hxzzdvvdcgk22ji7mwrfnd5nnwll6kb11i364v";
   };
 
