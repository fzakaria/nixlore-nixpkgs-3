From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: lua support requires lua 5.3
Date: Wed, 10 Jan 2018 19:44:54 +0000
Message-ID: <33716.patch.ec5487a4e5a0@nixpkgs.nixlore.dev>
In-Reply-To: <33716@nixpkgs.nixlore.dev>
References: <33716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33716/commits/ec5487a4e5a06f89fdc83c0f41c5ddec84bee97c
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/33710#issuecomment-356680711

Fixes #33710.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0d310984ffe..2f89921e2d6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14453,6 +14453,7 @@ with pkgs;
 
   darktable = callPackage ../applications/graphics/darktable {
     inherit (gnome2) GConf libglade;
+    lua = lua5_3;
     pugixml = pugixml.override { shared = true; };
   };
 
