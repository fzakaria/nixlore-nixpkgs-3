From: "Ian-Woo Kim" <ianwookim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] minor changes
Date: Mon, 25 May 2015 19:35:17 +0000
Message-ID: <7993.patch.c6b031d32bae@nixpkgs.nixlore.dev>
In-Reply-To: <7993@nixpkgs.nixlore.dev>
References: <7993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7993/commits/c6b031d32bae47f497050f5586ecd3f5ed3740b6
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 217ef62a1f62..6012499b0683 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -47,19 +47,19 @@ let
       mountPoint = mkOption {
         example = "/mnt/usb";
         type = types.str;
-        description = "Mount point on the container file system";
+        description = "Mount point on the container file system.";
       };
       hostPath = mkOption {
         default = null;
         example = "/home/alice";
-        type = types.uniq (types.nullOr types.string);
-        description = "Location of the host path to be mounted";
+        type = types.nullOr types.str;
+        description = "Location of the host path to be mounted.";
       };
       isReadOnly = mkOption {
         default = true;
         example = true;
         type = types.bool;
-        description = "Determine whether the mounted path will be accessed in read-only mode";
+        description = "Determine whether the mounted path will be accessed in read-only mode.";
       };
     };
     
