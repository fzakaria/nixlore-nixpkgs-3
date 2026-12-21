From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/sabnzbd: use package maintainers
Date: Mon, 21 Dec 2026 21:37:07 +0000
Message-ID: <605725.patch.492e2da3cf43@nixpkgs.nixlore.dev>
In-Reply-To: <605725@nixpkgs.nixlore.dev>
References: <605725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605725/commits/492e2da3cf43822f47b9a426e64f1ec8ffb6619b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sabnzbd-module.nix | 4 ++--
 nixos/tests/sabnzbd.nix        | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/sabnzbd-module.nix b/nixos/tests/sabnzbd-module.nix
index 7a0cbbae928c..cb1f044835bf 100644
--- a/nixos/tests/sabnzbd-module.nix
+++ b/nixos/tests/sabnzbd-module.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ pkgs, ... }:
 let
   common-config =
     { pkgs, ... }:
@@ -57,7 +57,7 @@ let
 in
 {
   name = "sabnzbd";
-  meta.maintainers = with lib.maintainers; [ jojosch ];
+  meta.maintainers = pkgs.sabnzbd.meta.maintainers;
 
   node.pkgsReadOnly = false;
   defaults.nixpkgs.config.allowUnfreePackages = [ "unrar" ];
diff --git a/nixos/tests/sabnzbd.nix b/nixos/tests/sabnzbd.nix
index 20966d69cb35..bf1ecb0c1993 100644
--- a/nixos/tests/sabnzbd.nix
+++ b/nixos/tests/sabnzbd.nix
@@ -1,7 +1,7 @@
-{ lib, ... }:
+{ pkgs, ... }:
 {
   name = "sabnzbd";
-  meta.maintainers = with lib.maintainers; [ jojosch ];
+  meta.maintainers = pkgs.sabnzbd.meta.maintainers;
 
   node.pkgsReadOnly = false;
   defaults.nixpkgs.config.allowUnfreePackages = [ "unrar" ];
