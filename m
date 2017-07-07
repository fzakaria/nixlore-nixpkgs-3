From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nonexistent directories in PATH
Date: Fri, 07 Jul 2017 00:53:34 +0000
Message-ID: <27195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27195
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
My PATH appears to have several directory entries that do not really exist. Specifically, I have:
```
/home/[USER]/bin
/etc/per-user-pkgs/[USER]/bin
/home/[USER]/.nix-profile/bin
/nix/var/nix/profiles/default/bin
```
Where do these come from? Are they needed in some instances or are they truly erroneous?

It wouldn't matter much, but I use the Fish shell, and receive:
```
set: Warning: $PATH entry "/home/[USER]/bin" is not valid (No such file or directory)
set: Warning: $PATH entry "/etc/per-user-pkgs/[USER]/bin" is not valid (No such file or directory)
set: Warning: $PATH entry "/home/[USER]/.nix-profile/bin" is not valid (No such file or directory)
set: Warning: $PATH entry "/nix/var/nix/profiles/default/bin" is not valid (No such file or directory)
```
each time I log in :)

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`17.09.git.3f8f8bf (Hummingbird)`

* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.11`

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"17.09.git.3f8f8bf5f6"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
`build-use-sandbox = true`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27195
