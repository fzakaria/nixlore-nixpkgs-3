From: "Scott Olson" <scott@solson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Require at least one of url or urls in fetchurl.
Date: Fri, 19 Feb 2016 04:43:16 +0000
Message-ID: <13111.patch.43a523526dfe@nixpkgs.nixlore.dev>
In-Reply-To: <13111@nixpkgs.nixlore.dev>
References: <13111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13111/commits/43a523526dfe924e59b0eadf9319bb1a72fad743
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 2c802bb3679c..d4b46cf9e9d4 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -85,7 +85,7 @@ in
 }:
 
 assert builtins.isList urls;
-assert urls == [] || url == "";
+assert (urls == []) != (url == "");
 
 
 let
