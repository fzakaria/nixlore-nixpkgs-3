From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: fix mysql test after #63862
Date: Wed, 03 Jul 2019 00:19:53 +0000
Message-ID: <64199.c507890535@nixpkgs.nixlore.dev>
In-Reply-To: <64199@nixpkgs.nixlore.dev>
References: <64199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64199#issuecomment-507890535
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright tracked down the larger problem. I made the incorrect assumption that `writeShellScript` would pass the `-e` flag to `sh`, but it does not.

@deliciouslytyped I assume it is on purpose that the `-e` flag is not passed, right?
@thorstenweber83 Do you mind applying this to your PR as a second commit:
```
~/nixpkgs> git diff
diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 177e742d65e..3b5950c02e7 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -319,7 +319,9 @@ in
           ExecStart = "${mysql}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions} $_WSREP_NEW_CLUSTER $_WSREP_START_POSITION";
           ExecStartPost =
             let
-              setupScript = pkgs.writeShellScript "mysql-setup" ''
+              setupScript = pkgs.writeText "mysql-setup" ''
+                #!${pkgs.runtimeShell} -e
+
                 ${optionalString (!hasNotify) ''
                   # Wait until the MySQL server is available for use
                   count=0
```
