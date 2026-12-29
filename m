From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/victorialogs: inherit maintainers from package
Date: Tue, 29 Dec 2026 12:52:24 +0000
Message-ID: <608920.patch.86e14f06f250@nixpkgs.nixlore.dev>
In-Reply-To: <608920@nixpkgs.nixlore.dev>
References: <608920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608920/commits/86e14f06f2503beb17b0822fc58e2b218bc21ee5
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/victorialogs/local-write.nix               | 6 ++++--
 nixos/tests/victorialogs/remote-write-with-vlagent.nix | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/victorialogs/local-write.nix b/nixos/tests/victorialogs/local-write.nix
index 6afc8e33378a..b8c8007b2ab2 100644
--- a/nixos/tests/victorialogs/local-write.nix
+++ b/nixos/tests/victorialogs/local-write.nix
@@ -1,7 +1,9 @@
-{ lib, ... }:
+{ pkgs, ... }:
 {
   name = "victorialogs-local-write";
-  meta.maintainers = with lib.maintainers; [ marie ];
+  meta = {
+    inherit (pkgs.victorialogs.meta) maintainers;
+  };
 
   containers.machine =
     { pkgs, ... }:
diff --git a/nixos/tests/victorialogs/remote-write-with-vlagent.nix b/nixos/tests/victorialogs/remote-write-with-vlagent.nix
index 115ce2665743..43826cc0de02 100644
--- a/nixos/tests/victorialogs/remote-write-with-vlagent.nix
+++ b/nixos/tests/victorialogs/remote-write-with-vlagent.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs, ... }:
+{ pkgs, ... }:
 let
 
   username = "vltest";
@@ -7,7 +7,9 @@ let
 in
 {
   name = "victorialogs-remote-write-with-vlagent";
-  meta.maintainers = [ lib.maintainers.shawn8901 ];
+  meta = {
+    inherit (pkgs.victorialogs.meta) maintainers;
+  };
 
   containers.server =
     { pkgs, ... }:
