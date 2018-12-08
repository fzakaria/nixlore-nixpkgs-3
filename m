From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] remove configureFlags
Date: Sat, 08 Dec 2018 09:27:48 +0000
Message-ID: <51721.patch.8ef12bf9544f@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/8ef12bf9544f9d62974ab98d2841a8ea947ad46e
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 51001ffdb901..847212df5106 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -30,11 +30,6 @@ let
         buildInputs = [ gawk ] ++ extraBuildInputs;
         propagatedBuildInputs = stdenv.lib.optional is_extension gawkextlib;
 
-        configureFlags = stdenv.lib.optionals is_extension [
-          "--with-gawkextlib=${gawkextlib}/lib/"
-          "LDFLAGS=-L${gawkextlib}/lib"
-        ];
-
         postPatch = ''
           cd ${name}
         '';
