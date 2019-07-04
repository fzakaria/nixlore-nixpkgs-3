From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb: duplicating binary files in client and server packages
Date: Thu, 04 Jul 2019 20:15:24 +0000
Message-ID: <63723.c508569003@nixpkgs.nixlore.dev>
In-Reply-To: <63723@nixpkgs.nixlore.dev>
References: <63723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63723#issuecomment-508569003
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems the mysql_upgrade binary is hardcoded to expect the other binaries in the same directory:

```
$ PATH=/nix/store/58imvk1bcbamifbrblmbaiqqzn0gwxmb-mariadb-client-10.3.15/bin /nix/store/qmiz7b38a8kw2pcdpzys2kvxl4v8d8pb-mariadb-10.3.15/bin/mysql_upgrade 
FATAL ERROR: Can't execute '/nix/store/qmiz7b38a8kw2pcdpzys2kvxl4v8d8pb-mariadb-10.3.15/bin/mysqlcheck

$ cp /nix/store/qmiz7b38a8kw2pcdpzys2kvxl4v8d8pb-mariadb-10.3.15/bin/mysql_upgrade .
$ ./mysql_upgrade 
FATAL ERROR: Can't execute './mysql'

$ cp /nix/store/qmiz7b38a8kw2pcdpzys2kvxl4v8d8pb-mariadb-10.3.15/bin/mysql .
$ ./mysql_upgrade 
FATAL ERROR: Can't execute './mysqlcheck'

```

Probably the splitting works on other distros because the binaries all end up in /usr/bin anyway.
