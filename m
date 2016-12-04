From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxslt: fixed crossDrv, where no python is available
Date: Sun, 04 Dec 2016 14:51:11 +0000
Message-ID: <20899.patch.605f923e92b7@nixpkgs.nixlore.dev>
In-Reply-To: <20899@nixpkgs.nixlore.dev>
References: <20899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20899/commits/605f923e92b7e16ce008b0611bbd34fbc9e5cbfc
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxslt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
index df0543194791..ebad3fd3eb16 100644
--- a/pkgs/development/libraries/libxslt/default.nix
+++ b/pkgs/development/libraries/libxslt/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, fetchpatch, libxml2, findXMLCatalogs
-, pythonSupport ? true, python2
+, python2, pythonSupport ? (! stdenv ? cross)
 }:
 
 assert pythonSupport -> python2 != null;
