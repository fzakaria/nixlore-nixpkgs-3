From: "obadz" <obadz-git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-{generate-config/install/rebuild/manpages}: expose from nixpkgs for non-NixOS users
Date: Tue, 09 Aug 2016 16:27:46 +0000
Message-ID: <17616.patch.50592153ff43@nixpkgs.nixlore.dev>
In-Reply-To: <17616@nixpkgs.nixlore.dev>
References: <17616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17616/commits/50592153ff4304b493b7a408f4a0cf8ed06a45bc
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d89c076a14ad..b945ced7cfb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17188,6 +17188,15 @@ in
 
   nixos-container = callPackage ../tools/virtualization/nixos-container { };
 
+  nixos-default-config = import ../../nixos { inherit system; configuration = { }; };
+
+  inherit (nixos-default-config.config.system.build)
+    nixos-generate-config
+    nixos-install
+    nixos-rebuild;
+
+  nixos-manpages = nixos-default-config.config.system.build.manual.manpages;
+
   norwester-font = callPackage ../data/fonts/norwester  {};
 
   nut = callPackage ../applications/misc/nut { };
