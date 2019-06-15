From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zoneminder doesn't start mysql
Date: Sat, 15 Jun 2019 11:11:53 +0000
Message-ID: <63152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63152
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Zoneminder needs mysql to work at all but the service config doesn't start it.

I would either add
```
  services.mysql = {
    enable = true;
    package = pkgs.mysql;
  };
```

to the zoneminder service or tell people to start mysql themselves in the documentation.

I thought something was broken because I expect a service to start all its integral dependencies.

cc @peterhoeg @amazari 

### Steps to reproduce
```
  services.zoneminder = {
    enable = true;
    database = {
      createLocally = true;
    };
  };
```

Can't connect to database as shown at https://localhost:8095.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.5, NixOS, 19.09.git.98e3b90 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/store/y337wsnm6rkkcbhhljs0asc97s79m209-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63152
