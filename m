From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using postgis & postgresql inside a nix-shell
Date: Thu, 05 Apr 2018 00:18:08 +0000
Message-ID: <38369.c378784475@nixpkgs.nixlore.dev>
In-Reply-To: <38369@nixpkgs.nixlore.dev>
References: <38369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38369#issuecomment-378784475
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just a straight copy from the nixos module for postgresql + postgis.

However I found that this morning things have stopped working.

```
postgres=# CREATE EXTENSION postgis;
ERROR:  could not open extension control file "/nix/store/2bx59fxqmygincx79k3kk2bxc0ngc0zp-postgresql-9.6.6/share/extension/postgis.control": No such file or directory
STATEMENT:  CREATE EXTENSION postgis;
ERROR:  could not open extension control file "/nix/store/2bx59fxqmygincx79k3kk2bxc0ngc0zp-postgresql-9.6.6/share/extension/postgis.control": No such file or directory
```

The control files are missing. Even after garbage collecting and rebuilding. PostGIS no longer works.

Yesterday when I ran `CREATE EXTENSION postgis;` it did work normally. But today after deleting the entire database it doesn't.

This is weird, since this is not `postgis` problem. But a problem in the built expression for `postgresql-9.6.6`.
