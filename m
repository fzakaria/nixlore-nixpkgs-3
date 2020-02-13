From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchpatch: Allow using SRI hash instead of sha256
Date: Thu, 13 Feb 2020 06:48:17 +0000
Message-ID: <79987.patch.1eef9f46e2d1@nixpkgs.nixlore.dev>
In-Reply-To: <79987@nixpkgs.nixlore.dev>
References: <79987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79987/commits/1eef9f46e2d1033c5301483ec8f0f543283cf847
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpatch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index 71c0d4664983..92d049cce47c 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -13,7 +13,7 @@ in
 
 let
   # Make base-64 encoded SRI hash filename-safe using RFC 4648 §5
-  tmpname = lib.replaceStrings [ "+" "/" "=" ] [ "-" "_" "" ] args.sha256;
+  tmpname = lib.replaceStrings [ "+" "/" "=" ] [ "-" "_" "" ] (args.hash or args.sha256);
 in
 fetchurl ({
   postFetch = ''
