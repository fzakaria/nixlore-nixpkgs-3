From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Sun, 26 Aug 2018 05:13:19 +0000
Message-ID: <44994.c416014642@nixpkgs.nixlore.dev>
In-Reply-To: <44994@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#issuecomment-416014642
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's my config:
```
          services.nextcloud = {
            enable = true;
            https = true;
            nginx.enable = true;
            hostName = "nextcloud.example.com";
            autoconfig= {
              adminpass = "password";
              dbtype = "mysql";
              dbname = "nextcloud";
              dbuser = "root";
              dbpass = "";
              dbhost = "localhost";
            };
          };
          services.mysql = {
            enable = true;
            ensureDatabases = ["nextcloud"];
            ensureUsers = [{ ensurePermissions = { "nextcloud.*" = "ALL PRIVILEGES"; }; name = "nextcloud"; }];
            package = pkgs.mysql;
          };
          services.nginx.virtualHosts."nextcloud.example.com".listen = [
            { addr = "127.0.0.1"; port = 8080;  ssl = false; }
          ];
```

For some reason, The `nextcloud` user isn't able to login (using the `mysql` cli), but `root` works from there, and mysql listens both on `*:3306` and `/var/run/mysqld/mysqld.sock` (which is my I configured the root user for nextcloud for now). However, the error message from PHP suggests something with the PHP configuration / loaded modules (?) is wrong.
