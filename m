From: "steve-chavez" <stevechavezast@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use pname
Date: Mon, 11 Mar 2019 23:18:39 +0000
Message-ID: <57465.patch.285f421e1145@nixpkgs.nixlore.dev>
In-Reply-To: <57465@nixpkgs.nixlore.dev>
References: <57465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57465/commits/285f421e1145b3cb8386fec284ba81ab2847b090
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/tds_fdw.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
index dd6e743392a6..dbffab79a13e 100644
--- a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, postgresql, freetds }:
 
 stdenv.mkDerivation rec {
-  name = "tds_fdw-${version}";
+  pname = "tds_fdw";
   version = "1.0.8";
 
   buildInputs = [ postgresql freetds ];
 
   src = fetchFromGitHub {
     owner  = "tds-fdw";
-    repo   = "tds_fdw";
+    repo   =  pname;
     rev    = "refs/tags/v${version}";
     sha256 = "0dlv1imiy773yplqqpl26xka65bc566k2x81wkrbvwqagnwvcai2";
   };
