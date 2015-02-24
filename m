From: "j-keck" <j-keck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.postgresql does not work without local authentication
Date: Tue, 24 Feb 2015 20:04:07 +0000
Message-ID: <1735.c75834382@nixpkgs.nixlore.dev>
In-Reply-To: <1735@nixpkgs.nixlore.dev>
References: <1735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1735#issuecomment-75834382
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from pg 9.3 upwards there is [pg_isready](http://www.postgresql.org/docs/9.4/static/app-pg-isready.html).

without local authentication:

**psql fails:**

```
[root@nixos:~]# psql 
psql: FATAL:  no pg_hba.conf entry for host "[local]", user "root", database "root"
```

**pg_isready:**

```
[root@nixos:~]# pg_isready 
/tmp:5432 - accepting connections
```

maybe for the older pg versions, nixpkgs can ship a version of pg_isready.
with this change in `postStart`, there is no delay / error on startup.

```
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index de14c56..5ba3e0e 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -225,7 +225,7 @@ in
         # Wait for PostgreSQL to be ready to accept connections.
         postStart =
           ''
-            while ! psql --port=${toString cfg.port} postgres -c "" 2> /dev/null; do
+            while ! pg_isready 2> /dev/null; do 
                 if ! kill -0 "$MAINPID"; then exit 1; fi
                 sleep 0.1
             done
```
