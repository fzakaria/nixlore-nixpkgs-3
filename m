From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mysql inconsistent dataDir setting
Date: Thu, 25 Aug 2016 20:40:45 +0000
Message-ID: <17998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17998
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

mysql (mariadb) is built with `/var/lib/mysql` as datadir, but the default NixOS option for the mysql service is to run it with `/var/mysql` (no `lib/`). Because of this difference, using the recommended (most safe) way to reset root password[1] does not work:

```
$ sudo -u mysql mysqld_safe --init-file=/home/bfo/mysql-init
160825 22:33:08 mysqld_safe Logging to '/var/lib/mysql/mini.err'.
touch: cannot touch '/var/lib/mysql/mini.err': No such file or directory
chmod: cannot access '/var/lib/mysql/mini.err': No such file or directory
160825 22:33:08 mysqld_safe Starting mysqld daemon with databases from /var/lib/mysql
/run/current-system/sw/bin/mysqld_safe: line 144: /var/lib/mysql/mini.err: No such file or directory
/run/current-system/sw/bin/mysqld_safe: line 188: /var/lib/mysql/mini.err: No such file or directory
touch: cannot touch '/var/lib/mysql/mini.err': No such file or directory
chown: cannot access '/var/lib/mysql/mini.err': No such file or directory
chmod: cannot access '/var/lib/mysql/mini.err': No such file or directory
160825 22:33:08 mysqld_safe mysqld from pid file /var/lib/mysql/mini.pid ended
/run/current-system/sw/bin/mysqld_safe: line 144: /var/lib/mysql/mini.err: No such file or directory
```

`mysqld_safe --help` does not advertise a `--datadir` option that could have been used as workaround. So, either the user prepared for this and already set `services.mysql.dataDir = "/var/lib/mysql"` or (s)he would have to use the less secure and a bit more cumbersome password reset procedure.

I suggest that at some point the default datadir is set to `/var/lib/mysql`. Unfortunately, a breaking change.

[1] http://dev.mysql.com/doc/refman/5.7/en/resetting-permissions.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17998
