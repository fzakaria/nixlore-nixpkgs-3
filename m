From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reduce MariaDB size
Date: Wed, 01 Apr 2015 09:58:41 +0000
Message-ID: <7114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7114
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MariaDB package produces a 261 MB directory `$out/mysql-test`, which contributes quite a bit to the 491 MB total package size.

In the MySQL derivation, we remove this and some other cruft:

```
pkgs/servers/sql/mysql/5.5.x.nix:    rm -r $out/mysql-test $out/sql-bench $out/data
pkgs/servers/sql/mysql/5.5.x.nix:    rm $out/share/man/man1/mysql-test-run.pl.1
```

I guess the same should be done for MariaDB.

@shlevy @thoughtpolice @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7114
