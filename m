From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] experimental/multiple-mysqld-instances
Date: Sat, 03 Jan 2015 10:16:10 +0000
Message-ID: <5542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5542
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow instantiating multiple mysql instances.

Usage example of most current patch version:

```
  services.mysql.enable = true; // traditional

  // add another instance:
  service.mysql.services.mysql_on_tmp = {
    enable = true;
    port = 3307;
    package = pkgs.mysql55;
    dataDir = "/tmp/mysql";
    socketDir = "/tmp/mysql_tmpfs.socket";
    uid = 20000;
    gid = 20000;
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5542
base-commit: a3bff717386bc407e8b9a3c4704e2dcbc033181d
