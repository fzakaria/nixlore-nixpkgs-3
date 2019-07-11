From: "Ronald Leppink" <ronaldleppink@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: 1.14 -> 1.14.3
Date: Thu, 11 Jul 2019 10:49:55 +0000
Message-ID: <64619.patch.94e656a14201@nixpkgs.nixlore.dev>
In-Reply-To: <64619@nixpkgs.nixlore.dev>
References: <64619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64619/commits/94e656a14201be7b46a03c9f7df591102e3f4c96
X-GitHub-Login: rleppink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-server/default.nix | 7 ++++++-
 pkgs/top-level/all-packages.nix         | 3 ++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/minecraft-server/default.nix b/pkgs/games/minecraft-server/default.nix
index cc91d867f1d8..573bd32d5006 100644
--- a/pkgs/games/minecraft-server/default.nix
+++ b/pkgs/games/minecraft-server/default.nix
@@ -36,6 +36,12 @@ let
     });
 
 in {
+  minecraft-server_1_14_3 = common {
+    version = "1.14.3";
+    url    = "https://launcher.mojang.com/v1/objects/d0d0fe2b1dc6ab4c65554cb734270872b72dadd6/server.jar";
+    sha256 = "0f0v0kqz2v5758551yji1vj6xf43lvbma30v3crz4h7cpzq5c8ll";
+  };
+
   minecraft-server_1_14 = common {
     version = "1.14";
     url    = "https://launcher.mojang.com/v1/objects/f1a0073671057f01aa843443fef34330281333ce/server.jar";
@@ -53,5 +59,4 @@ in {
     url = "https://s3.amazonaws.com/Minecraft.Download/versions/1.12.2/minecraft_server.1.12.2.jar";
     sha256 = "0zhnac6yvkdgdaag0gb0fgrkgizbwrpf7s76yqdiknfswrs947zy";
   };
-
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45b72d011d20..7908b1237c4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21720,9 +21720,10 @@ in
 
   minecraft = callPackage ../games/minecraft { };
 
-  minecraft-server = minecraft-server_1_14;
+  minecraft-server = minecraft-server_1_14_3;
 
   inherit (callPackages ../games/minecraft-server { })
+    minecraft-server_1_14_3
     minecraft-server_1_14
     minecraft-server_1_13_2
     minecraft-server_1_12_2;
