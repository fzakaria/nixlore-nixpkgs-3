From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] backup: use gemdir
Date: Tue, 17 Jan 2017 23:55:21 +0000
Message-ID: <21962.patch.53cd750ec6ff@nixpkgs.nixlore.dev>
In-Reply-To: <21962@nixpkgs.nixlore.dev>
References: <21962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21962/commits/53cd750ec6ff96eb87782ba441c733eb9444239f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/backup/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/backup/default.nix b/pkgs/tools/backup/backup/default.nix
index 1890e8121c18..20c96b65a624 100644
--- a/pkgs/tools/backup/backup/default.nix
+++ b/pkgs/tools/backup/backup/default.nix
@@ -4,9 +4,7 @@ bundlerEnv {
   name = "backup_v4";
 
   ruby = ruby_2_1;
-  gemfile = ./Gemfile;
-  lockfile = ./Gemfile.lock;
-  gemset = ./gemset.nix;
+  gemdir = ./.;
 
   buildInputs = [ curl ];
 
