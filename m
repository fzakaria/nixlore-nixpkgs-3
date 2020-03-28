From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.mysql.ensureUsers fails with No database selected
Date: Sat, 28 Mar 2020 00:01:01 +0000
Message-ID: <83549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83549
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set 

```nix
{
  services = {
    mysql = {
      enable = true;

      ensureDatabases = [ "ostrov-tucnaku" ];
      ensureUsers = [
        { name = "ostrov-tucnaku"; ensurePermissions = { "`ostrov-tucnaku`.*" = "ALL PRIVILEGES"; }; }
      ];
    };
  };
}
```

but it causes the `mysql.service` to fail to start with:

```
Mar 28 00:48:43 azazel 1jay3f8bx2fir73rjb7rh3fgzdxca68a-mysql-setup[1001019]: ERROR 1046 (3D000) at line 2: No database selected
Mar 28 00:48:43 azazel systemd[1]: mysql.service: Control process exited, code=exited, status=1/FAILURE
```

The relevant line in the generated script:

```
( echo "CREATE USER IF NOT EXISTS 'ostrov-tucnaku'@'localhost' IDENTIFIED WITH unix_socket;"
  echo "GRANT ALL PRIVILEGES ON ostrov-tucnaku.* TO 'ostrov-tucnaku'@'localhost';"

) | /nix/store/5fvrws00fc2mp6sgab8qqq4qwds67x8c-mariadb-server-10.3.22/bin/mysql -u root -N
```

I am running nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83549
