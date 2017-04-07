From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.mysqlBackup don't work with default settings
Date: Fri, 07 Apr 2017 22:02:41 +0000
Message-ID: <24728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24728
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

the backup files get created but are empty.

### Steps to reproduce

1. configure mysqlBackup

```
  services.mysqlBackup = {
    enable = true;
    databases = [ "mysql" "piwik" "satzgenerator" ];
    location = "/var/backup/mysql";
    period = "0 4 * * *";
    singleTransaction = true;
  };
```

2. wait one day
3. see created archives

```
[root@atomic:~]# ll /var/backup/mysql/
insgesamt 12
-rw-r--r-- 1 mysql mysql 20  7. Apr 04:00 mysql.gz
-rw-r--r-- 1 mysql mysql 20  7. Apr 04:00 piwik.gz
-rw-r--r-- 1 mysql mysql 20  7. Apr 04:00 satzgenerator.gz
```

4. display content: `zcat /var/backup/mysql/mysql.gz` (nothing)

running the cron command manually (as root) works.

`/nix/store/d2bkgmfk8q1ak2iz17bw5bk08gq8k44v-mariadb-10.1.21/bin/mysqldump --single-transaction mysql | /nix/store/w1vlvxlavmz39by5xpnhva36q2lbi9hf-gzip-1.8/bin/gzip -c > test.gz`

i can't log in as user mysql, so maybe that is the problem?

```
[root@atomic:~]# su - mysql
This account is currently not available.
```

/cc @rbvermaa (creator of module)

## Technical details

* System: NixOS 17.03.902.536d3cac2e (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.902.536d3cac2e
* MySQL is actually MariaDB 10.1.21

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24728
