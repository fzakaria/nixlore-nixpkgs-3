From: "couchemar" <couchemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken PostgreSQL with plugins
Date: Wed, 26 Jun 2019 09:25:11 +0000
Message-ID: <63805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63805
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This commit https://github.com/NixOS/nixpkgs/commit/f5e7e1c24b020e786053e852bb35d8df7ae0a097 (https://github.com/NixOS/nixpkgs/pull/62271, https://github.com/NixOS/nixpkgs/issues/62235) broke working of the postgresql with plugins https://github.com/NixOS/nixpkgs/blob/cdb032dff2229ae0dbe90541052a7e16fa5398d9/nixos/modules/services/databases/postgresql.nix#L12-L23
Now extensions are located in different directories: `share/extension` for `extraPlugins` and `share/postgresql/extension` for builtin plugins.


### Steps to reproduce
```
$ cat test.nix 
let pkgs = import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/master.tar.gz) {};
in
with pkgs;
buildEnv {
  name = "test";
  paths = [postgresql postgresql.lib postgis];
  buildInputs = [ makeWrapper ];
  postBuild =
    ''
          mkdir -p $out/bin
          rm $out/bin/{pg_config,postgres,pg_ctl}
          cp --target-directory=$out/bin ${postgresql}/bin/{postgres,pg_config,pg_ctl}
          wrapProgram $out/bin/postgres --set NIX_PGLIBDIR $out/lib
    '';
}

$ nix-build test.nix
/nix/store/h0r36qx8zy3n397lsw6ah9wd1myma6yr-test

$ ls result/share/extension
postgis--2.0.0--2.5.2.sql  postgis--2.4.4--2.5.2.sql
...

$ ls result/share/postgresql/extension
adminpack--1.0--1.1.sql          dict_int.control                      isn--unpackaged--1.0.sql
...
```



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.52, NixOS, 19.03.172979.8634c3b6199 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172979.8634c3b6199"`
 - channels(andrey): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63805
