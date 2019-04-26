From: "Stanislas" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add minecraft-server_1_14 in all-packages.nix
Date: Fri, 26 Apr 2019 12:03:28 +0000
Message-ID: <60264.patch.a282ff47d752@nixpkgs.nixlore.dev>
In-Reply-To: <60264@nixpkgs.nixlore.dev>
References: <60264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60264/commits/a282ff47d752e2c0eb00a6e21ae203c19e7b80d7
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65a90980f2ee..293b21c786fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21273,9 +21273,10 @@ in
 
   minecraft = callPackage ../games/minecraft { };
 
-  minecraft-server = minecraft-server_1_13_2;
+  minecraft-server = minecraft-server_1_14;
 
   inherit (callPackages ../games/minecraft-server { })
+    minecraft-server_1_14
     minecraft-server_1_13_2
     minecraft-server_1_13_1
     minecraft-server_1_13_0
