From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] couchdb: 2.0.0 -> 2.1.1 (addresses CVE-2017-12635 & CVE-2017-12636)
Date: Sun, 19 Nov 2017 21:11:58 +0000
Message-ID: <31838.patch.ec5d15a27607@nixpkgs.nixlore.dev>
In-Reply-To: <31838@nixpkgs.nixlore.dev>
References: <31838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31838/commits/ec5d15a276073d7b389b0ef75fa76d04b9185f97
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/couchdb/couchdb2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/couchdb/couchdb2.nix b/pkgs/servers/http/couchdb/couchdb2.nix
index 1e56a2dac48d..ba7b79b7eefd 100644
--- a/pkgs/servers/http/couchdb/couchdb2.nix
+++ b/pkgs/servers/http/couchdb/couchdb2.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation rec {
   name = "couchdb-${version}";
-  version = "2.0.0";
+  version = "2.1.1";
 
   src = fetchurl {
     url = "mirror://apache/couchdb/source/${version}/apache-${name}.tar.gz";
-    sha256 = "1jkfx6g9anrgmkhrkcn50axcamragranwsciw1rhmi86rglkrbyc";
+    sha256 = "1k3v9v05417087b6fcj5yv03wl6i61xqrrhp0prl9b3ir2mmbwnm";
   };
 
   buildInputs = [ erlang icu openssl spidermonkey makeWrapper ];
