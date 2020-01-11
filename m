From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgres ensurePermissions not working
Date: Sat, 11 Jan 2020 14:01:26 +0000
Message-ID: <77515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77515
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following config does give errors when building. But it has no effects on user permissions. I had to run the same command in a psql terminal to get the desired effects.

```
services.postgresql.ensureDatabases = ["mydb"];
services.postgresql.ensureUsers =	[
    {
        name = "me";
        ensurePermissions = {
          "DATABASE mydb" = "ALL PRIVILEGES";
          "ALL TABLES IN SCHEMA public" = "ALL";
        };
      }
];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77515
