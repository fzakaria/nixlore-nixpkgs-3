From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add useful error message when /nix/var/nix/binary-cache-v3.sqlite is corrupted
Date: Wed, 03 Sep 2014 22:06:44 +0000
Message-ID: <3958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3958
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got a corrupted binary-cache-v3 and it took a while to figure out what to do.

Basically this is what a user will see in this case:

``` shell
# nixos-rebuild -k --cores 16 switch 
building Nix...
building the system configuration...
download-from-binary-cache.pl: DBD::SQLite::st execute failed: database disk image is malformed at /nix/store/48syzm08vcmpcyf5klx7jfsjc8hgpz8m-nix-1.7/libexec/nix/substituters/download-from-binary-cache.pl line 363.
error: substituter `download-from-binary-cache.pl' died unexpectedly
```

Instead, the user should be instructed to run:

``` shell
sqlite3 /nix/var/nix/binary-cache-v3.sqlite "pragma integrity_check"
```

and/or delete that file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3958
