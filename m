From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Where did mysqldump go?
Date: Tue, 02 Jul 2019 11:00:50 +0000
Message-ID: <64132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64132
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I can't find `mysqldump` after #44343. There is no `mysqldump` package and no `mariadb.client` or `mariadb-client` package.
I don't know how to install it. I think that this is a usability issue and it should be documented or important admin tools should be added back.

cc @Izorkin
### Steps to reproduce
NixOS configuration:
```
services.mysql.enable = true;
services.mysql.pkg = pkgs.mysql;
```
Bash:
`mysqldump` yields "command not found".
`nix-env -i mariadb-client` matches no derivations.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.56, NixOS, 19.09pre184242.1ab2e927a63 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre184383.e8d00113e23"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64132
