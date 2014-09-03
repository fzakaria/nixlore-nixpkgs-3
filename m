From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql extra configuration settings
Date: Wed, 03 Sep 2014 08:38:50 +0000
Message-ID: <3951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3951
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I wish:
My server's sql dump supports character mappings such as utf8mb4, I wish to get my local machine running `mysql  Ver 14.14 Distrib 5.5.37, for Linux (x86_64) using readline 5.1` obtained via `nix-env -i` to accept these characters.

What I get:
`$ mysql -h localhost -u sjm -p ejabberd < ejabberd-03-09-2014.sql` returns: `ERROR 1115 (42000) at line 10: Unknown character set: 'utf8mb4'`

I presume I need to modify my configuration.nix to allow for this character format:
```
services = {
   mysql = {
      enable = true;
      package = pkgs.mysql;
         extraOptions = {
            character-set-server = utf8mb4;
            collation-server = utf8mb4_unicode_ci;
         };
    };
};
```
This fails with:
```
$ sudo nixos-rebuild switch
building Nix...
error: undefined variable `utf8mb4' at /etc/nixos/configuration.nix:68:28
(use `--show-trace' to show detailed location information)
error: undefined variable `utf8mb4' at /etc/nixos/configuration.nix:68:28
(use `--show-trace' to show detailed location information)
building the system configuration...
error: undefined variable `utf8mb4' at /etc/nixos/configuration.nix:68:28
(use `--show-trace' to show detailed location information)
```
How does one properly configure mysql to support these types of configurations?

Thank you.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3951
