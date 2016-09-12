From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] svnserve module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:56 +0000
Message-ID: <18526.patch.e94f42fad12f@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/e94f42fad12f40e0774700383592ff44d2c6e452
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/svnserve.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/svnserve.nix b/nixos/modules/services/misc/svnserve.nix
index c74befac749d..fd6c4bf8c773 100644
--- a/nixos/modules/services/misc/svnserve.nix
+++ b/nixos/modules/services/misc/svnserve.nix
@@ -17,10 +17,7 @@ in
 
     services.svnserve = {
 
-      enable = mkOption {
-        default = false;
-        description = "Whether to enable svnserve to serve Subversion repositories through the SVN protocol.";
-      };
+      enable = mkEnableOption "svnserve to serve Subversion repositories through the SVN protocol";
 
       svnBaseDir = mkOption {
         default = "/repos";
