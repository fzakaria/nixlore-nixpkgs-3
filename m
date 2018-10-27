From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Prefer `mv` for clarity
Date: Sat, 27 Oct 2018 14:02:09 +0000
Message-ID: <49266.patch.354cfaba5d93@nixpkgs.nixlore.dev>
In-Reply-To: <49266@nixpkgs.nixlore.dev>
References: <49266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49266/commits/354cfaba5d9373b9b57045dbb3522eae07291b5a
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It feels like a good idea to avoid having pppd files in multiple locations.
---
 pkgs/misc/cups/drivers/splix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/drivers/splix/default.nix b/pkgs/misc/cups/drivers/splix/default.nix
index 13b16077e4e9..012b37959d8f 100644
--- a/pkgs/misc/cups/drivers/splix/default.nix
+++ b/pkgs/misc/cups/drivers/splix/default.nix
@@ -31,7 +31,7 @@ in stdenv.mkDerivation {
   };
 
   postPatch = ''
-    cp *.ppd ppd/
+    mv -v *.ppd ppd/
     substituteInPlace src/pstoqpdl.cpp \
       --replace "RASTERDIR \"/\" RASTERTOQPDL" "\"$out/lib/cups/filter/rastertoqpdl\"" \
       --replace "RASTERDIR" "\"${cups-filters}/lib/cups/filter\"" \
