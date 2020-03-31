From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Tue, 31 Mar 2020 08:26:33 +0000
Message-ID: <82711.c606477312@nixpkgs.nixlore.dev>
In-Reply-To: <82711@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#issuecomment-606477312
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli found correct method to ignore `environment.memoryAllocator.provider`
```
diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index f9e657f5774..7dc313b7239 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -378,6 +378,7 @@ in
           RuntimeDirectoryMode = "0755";
           Restart = "on-abort";
           RestartSec = "5s";
+          InaccessiblePaths = "/etc/ld-nix.so.preload";
           # The last two environment variables are used for starting Galera clusters
           ExecStart = "${mysql}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions} $_WSREP_NEW_CLUSTER $_WSREP_START_POSITION";
           ExecStartPost =

```
This is variant correct?
