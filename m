From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Sun, 26 Aug 2018 00:47:47 +0000
Message-ID: <44994.c416005875@nixpkgs.nixlore.dev>
In-Reply-To: <44994@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#issuecomment-416005875
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using it with similar config to this on two machines (redacted):
```
  services.nextcloud = {
    enable = true;
    hostName = "nextcloud.example.com";
    nginx.enable = true;
    https = true;
    autoconfig = {
      dbtype = "pgsql";
      dbname = "nextcloud";
      dbuser = "nextcloud";
      dbpass = "password";
      dbhost = "localhost";
      adminlogin = "admin";
      adminpass = "password";
    };
  };
  services.postgresql = {
      enable = true;
      initialScript = pkgs.writeText "psql-init" ''
        CREATE ROLE nextcloud WITH LOGIN PASSWORD 'password';
        CREATE DATABASE nextcloud WITH OWNER nextcloud;
      '';
    };
```
