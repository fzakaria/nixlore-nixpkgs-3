From: "Ivan Timokhin" <dev@ivan.timokhin.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] junicode: split name into pname and version
Date: Sun, 08 Mar 2020 11:23:00 +0000
Message-ID: <82044.patch.9c7dc00719c9@nixpkgs.nixlore.dev>
In-Reply-To: <82044@nixpkgs.nixlore.dev>
References: <82044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82044/commits/9c7dc00719c9414ea3a2b04a77da250dd25694e7
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/junicode/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/junicode/default.nix b/pkgs/data/fonts/junicode/default.nix
index 950a909235f3..1e1341932f56 100644
--- a/pkgs/data/fonts/junicode/default.nix
+++ b/pkgs/data/fonts/junicode/default.nix
@@ -1,9 +1,12 @@
 { lib, fetchzip }:
 
-fetchzip {
-  name = "junicode-1.002";
+let
+  pname = "junicode";
+  version = "1.002";
+in fetchzip {
+  name = "${pname}-${version}";
 
-  url = mirror://sourceforge/junicode/junicode/junicode-1.002/junicode-1.002.zip;
+  url = "mirror://sourceforge/junicode/junicode/junicode-${version}/junicode-${version}.zip";
 
   postFetch = ''
     mkdir -p $out/share/fonts
