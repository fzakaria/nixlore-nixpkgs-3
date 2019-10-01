From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] openmoji: fix array shell variable, don't only process the first code :)
Date: Tue, 01 Oct 2019 13:45:50 +0000
Message-ID: <70177.patch.68cbdf8fe5d9@nixpkgs.nixlore.dev>
In-Reply-To: <70177@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177/commits/68cbdf8fe5d9ec15ae569b17f7dd7e33f7b496bb
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/openmoji/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
index 0e6843c07451..36cb0b1ee245 100644
--- a/pkgs/data/fonts/openmoji/default.nix
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -47,9 +47,9 @@ in stdenv.mkDerivation rec {
       cp "./black/svg/$filename" "./font/tmp-black/$filename"
     done
 
-    hexcodes=($(uniq<<<"$hexcodes"))
+    hexcodes=($(uniq<<<"''${hexcodes[@]}"))
 
-    for h in $hexcodes; do
+    for h in ''${hexcodes[@]}; do
       filename="$h.svg"
       if [ ! -e "./color/svg/$filename" ]; then
         echo "$h is missing -> substitute with \"Missing Glyph\": $filename"
