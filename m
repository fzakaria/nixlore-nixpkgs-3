From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] Make fetchGnomeSource availabable as top-level pkg infra
Date: Thu, 07 Jun 2018 11:24:14 +0000
Message-ID: <41627.patch.02f45b63ecb8@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627/commits/02f45b63ecb8c7ceca6d5e31b2e2a1800f576a77
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b7800301fde..1e50915e950f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19789,6 +19789,7 @@ with pkgs;
   });
 
   gnome3 = recurseIntoAttrs (callPackage ../desktops/gnome-3 { });
+  inherit (gnome3) fetchGnomeSource;
 
   gnomeExtensions = recurseIntoAttrs {
     appindicator = callPackage ../desktops/gnome-3/extensions/appindicator { };
