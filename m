From: "dR3b" <dR3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana - Migration failed err: pq: relation \"UQE_user_login\" already exists"
Date: Mon, 15 Jul 2019 05:22:28 +0000
Message-ID: <64281.c511277292@nixpkgs.nixlore.dev>
In-Reply-To: <64281@nixpkgs.nixlore.dev>
References: <64281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64281#issuecomment-511277292
X-GitHub-Login: dR3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse 
I don't understand this right now. I use the following and it worked without any problems.
```
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
    ensureDatabases = [ "grafana" ];
    ensureUsers = [
      { name = "grafana";
        ensurePermissions = { "grafana.*" = "ALL PRIVILEGES"; };
      }
    ];
  };
```
It creates the DB and everything works.
