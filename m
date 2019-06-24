From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mysql: don't run parts of mysqld.service as root
Date: Mon, 24 Jun 2019 06:51:14 +0000
Message-ID: <61589.c504881838@nixpkgs.nixlore.dev>
In-Reply-To: <61589@nixpkgs.nixlore.dev>
References: <61589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61589#issuecomment-504881838
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse you're right, I use a postStart script to secure access like mysql_secure_installation does and set up socket authentication for root:

```nix
systemd.services.mysql.postStart = ''
    ( echo "ALTER USER root@localhost IDENTIFIED WITH unix_socket;"
      echo "ALTER USER root@'127.0.0.1' IDENTIFIED WITH unix_socket;"
      echo "ALTER USER root@'::1' IDENTIFIED WITH unix_socket;"

      echo "DELETE FROM mysql.user WHERE User=''';"
      echo "DELETE FROM mysql.user WHERE User='root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');"
      echo "DROP DATABASE IF EXISTS test;"
      echo "DELETE FROM mysql.db WHERE Db='test' OR Db='test\\_%';"
      echo "FLUSH PRIVILEGES;"
    ) | ${mysql}/bin/mysql -u root -N
  '';
```
