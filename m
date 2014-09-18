From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added lua-filesystem module built with lua-5.1
Date: Thu, 18 Sep 2014 13:18:24 +0000
Message-ID: <4142.patch.e8c215980942@nixpkgs.nixlore.dev>
In-Reply-To: <4142@nixpkgs.nixlore.dev>
References: <4142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4142/commits/e8c2159809428a5f4d6abcfe153cd82d6bda5d78
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82f951284173..47657c5864c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3687,6 +3687,7 @@ let
   };
   lua5_expat = callPackage ../development/interpreters/lua-5/expat.nix {};
   lua5_filesystem = callPackage ../development/interpreters/lua-5/filesystem.nix {};
+  lua51_filesystem = lua5_filesystem.override { lua5=lua5_1; };
   lua5_sec = callPackage ../development/interpreters/lua-5/sec.nix { };
 
   luarocks = callPackage ../development/tools/misc/luarocks {
