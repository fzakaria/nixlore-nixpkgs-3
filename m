From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbuffer: use version variable
Date: Sat, 31 Oct 2015 12:47:51 +0000
Message-ID: <10747.patch.969ebc3e16f3@nixpkgs.nixlore.dev>
In-Reply-To: <10747@nixpkgs.nixlore.dev>
References: <10747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10747/commits/969ebc3e16f3986d323ee57b24d5b8681b50544c
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mbuffer/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/mbuffer/default.nix b/pkgs/tools/misc/mbuffer/default.nix
index 356818369311..b75b5dfbebd5 100644
--- a/pkgs/tools/misc/mbuffer/default.nix
+++ b/pkgs/tools/misc/mbuffer/default.nix
@@ -3,10 +3,11 @@
  } :
 
 stdenv.mkDerivation rec {
-  name = "mbuffer-20151012";
+  version = "20151002";
+  name = "mbuffer-${version}";
 
   src = fetchurl {
-    url = "http://www.maier-komor.de/software/mbuffer/mbuffer-20151002.tgz";
+    url = "http://www.maier-komor.de/software/mbuffer/mbuffer-${version}.tgz";
     sha256 = "04pz70jr7fkdyax7b67g9jr0msl6ff2i8s6fl8zginqz5rrxckqk";
   };
 
