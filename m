From: "Dhananjay Balan" <dhananjay@cliqz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Shellinabox 2.19 -> 2.20
Date: Thu, 29 Dec 2016 01:33:36 +0000
Message-ID: <21486.patch.59cf49b75fb4@nixpkgs.nixlore.dev>
In-Reply-To: <21486@nixpkgs.nixlore.dev>
References: <21486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21486/commits/59cf49b75fb46c9fcbae1a603d0aff786063c22d
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should fix shellinabox vulnarabilities from https://github.com/NixOS/nixpkgs/issues/21457
---
 pkgs/servers/shellinabox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/shellinabox/default.nix b/pkgs/servers/shellinabox/default.nix
index c9f4e2d253f9..cad349c4b51f 100644
--- a/pkgs/servers/shellinabox/default.nix
+++ b/pkgs/servers/shellinabox/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, autoreconfHook, pam, openssl, openssh, shadow, makeWrapper }:
 
 stdenv.mkDerivation rec {
-  version = "2.19";
+  version = "2.20";
   name = "shellinabox-${version}";
 
   src = fetchFromGitHub {
     owner = "shellinabox";
     repo = "shellinabox";
-    rev = "1a8010f2c94a62e7398c4fa130dfe9e099dc55cd";
-    sha256 = "16cr7gbnh6vzsxlhg9j9avqrxbhbkqhsbvh197b0ccdwbb04ysan";
+    rev = "v${version}";
+    sha256 = "1hmfayh21cks2lyj572944ll0mmgsxbnj981b3hq3nhdg8ywzjfr";
   };
 
   patches = [ ./shellinabox-minus.patch ];
