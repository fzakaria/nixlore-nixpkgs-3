From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] longview nixos module: improve description for mysql password config options
Date: Sun, 01 Nov 2015 11:00:19 +0000
Message-ID: <10773.patch.33f869ba1eec@nixpkgs.nixlore.dev>
In-Reply-To: <10773@nixpkgs.nixlore.dev>
References: <10773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10773/commits/33f869ba1eec1aaecfab992adf2886d13231866a
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/longview.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/longview.nix b/nixos/modules/services/monitoring/longview.nix
index 955b33a5c0c7..770d56e60efb 100644
--- a/nixos/modules/services/monitoring/longview.nix
+++ b/nixos/modules/services/monitoring/longview.nix
@@ -70,14 +70,16 @@ in
         description = ''
           The user for connecting to the MySQL database. If provided,
           Longview will connect to MySQL and collect statistics about
-          queries, etc.
+          queries, etc. This user does not need to have been granted
+          any extra privileges.
         '';
       };
 
       mysqlPassword = mkOption {
         type = types.str;
         description = ''
-          The password corresponding to mysqlUser.
+          The password corresponding to mysqlUser.  Warning: this is
+          stored in cleartext in the Nix store!
         '';
       };
     };
