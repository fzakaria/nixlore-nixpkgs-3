From: "Casey Ransom" <casey@dailykos.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis-dump: add redis-load
Date: Mon, 18 May 2020 18:07:18 +0000
Message-ID: <88083.patch.ec1f8e266cb0@nixpkgs.nixlore.dev>
In-Reply-To: <88083@nixpkgs.nixlore.dev>
References: <88083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88083/commits/ec1f8e266cb0094993792d0f770cc5929743b7ce
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a companion script that will restore the dumped json.
---
 pkgs/development/tools/redis-dump/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/redis-dump/default.nix b/pkgs/development/tools/redis-dump/default.nix
index 2c93ef47d697..2d4acd724d39 100644
--- a/pkgs/development/tools/redis-dump/default.nix
+++ b/pkgs/development/tools/redis-dump/default.nix
@@ -3,7 +3,7 @@
 bundlerApp {
   pname = "redis-dump";
   gemdir = ./.;
-  exes = [ "redis-dump" ];
+  exes = [ "redis-dump" "redis-load" ];
 
   passthru.updateScript = bundlerUpdateScript "redis-dump";
 
