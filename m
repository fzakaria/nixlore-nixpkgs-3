From: "cgensoul" <cgensoul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package with attribute path nixpkgs.mysql-client.dev is incoherent on darwin
Date: Wed, 21 Aug 2019 00:53:14 +0000
Message-ID: <67144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67144
X-GitHub-Login: cgensoul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The mysql lib names installed by the package nixpkgs.mysql-client.dev are not coherent with `mysql_config --libs` output (mysql_config being installed by the same package). More specifically the command outputs :

`[nix-shell:~/]$ mysql_config --lib`
`-L/nix/store/3qprs4gb7jdiz0z6a18cf827rrhg92ri-mariadb-client-10.3.17-dev/lib/mysql/ -lmariadb`

while the store doesn't contain the libmariadb.a (the derivation of the package seems to specifically remove it on line 143).

`[nix-shell:~/]$ ls /nix/store/3qprs4gb7jdiz0z6a18cf827rrhg92ri-mariadb-client-10.3.17-dev/lib/`
`libmariadbclient.a  libmysqlclient.a  libmysqlclient_r.a  libmysqlservices.a  plugin`

**Expected behavior**
The lib should be present under the name libmariadb.a or mysql_config --libs should output one of the present lib name.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

2 copied (0.0 MiB), 0.0 MiB DL]
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(username): `"nixpkgs-19.09pre189146.c2742295fb1"`
 - nixpkgs: `/Users/username/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67144
