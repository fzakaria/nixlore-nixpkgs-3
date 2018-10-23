From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql-workbench: Authentication plugin 'caching_sha2_password' cannot be loaded: /nix/store/72ma1cha9j8v3blvn23xdmxmn9l2is8r-mysql-5.7.20/lib/mysql/plugin/caching_sha2_password.so: cannot open shared object file: No such file or directory
Date: Tue, 23 Oct 2018 17:14:27 +0000
Message-ID: <48902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48902
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't connect to a MySQL instance. It works with a Mariadb instance but maybe it's not using the same plugin.

![image](https://user-images.githubusercontent.com/24027/47378020-daf19680-d6c4-11e8-882e-6687b95fea7a.png)


### Steps to reproduce

Start a MySQL instance with docker:
`docker run -d -p 3306:3306 -e MYSQL_ROOT_PASSWORD=some_long_password mysql`

Try to connect with mysql-workbench.

## Technical details

I installed mysql-workbench with home-manager.

I'm using mysql-workbench **6.3**.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.03.133311.5d19e3e78fb (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03, nixos-unstable-19.03pre155751.45a419ab5a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48902
