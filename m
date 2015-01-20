From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Owncloud
Date: Tue, 20 Jan 2015 13:47:06 +0000
Message-ID: <5869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5869
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to try it out put this inside services:

```
    postgresql = {
      enable = true;
      package = pkgs.postgresql94;
      authentication = ''
        local owncloud all trust
        local all all trust
      '';
    };

    httpd = {
      enable = true;
      adminAddr = "admin@example.org";
      restartSec = "5s";
      extraSubservices =
        [ {
          serviceType = "owncloud";
          dbServer = "localhost:/tmp/.s.PGSQL.5432";
          dbPassword = "foobar";
          adminUser = "admin";
          adminPassword = "admin";
          libreofficePath = "${pkgs.libreoffice}/bin/libreoffice";
        } ];
    };
```

I added restartSec option because first time it takes more than 100ms (default) with 100ms time limit apache goes into restart loop

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5869
base-commit: 1defdb972e3dedb309fd7a67e0774ad3155f5c87
