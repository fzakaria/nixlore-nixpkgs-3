From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using vim.ftNix = false in ~/.nixpkgs/config.nix makes vim inaccessible.
Date: Wed, 12 Apr 2017 18:23:18 +0000
Message-ID: <24852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24852
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `vim.ftNix` option in config.nix is used to modify the behavior of vim_configurable, but it makes the `vim` package stop being evaluated. This is the same as if you set `vim.breakMe = false` seemingly setting nonexistant properties as false will break this.


### Steps to reproduce

Add `vim.ftNix = false` to ~/.nixpkgs/config.nix

Try `nix-env -iA nixpkgs.vim` and `nix-env -qa vim`

## Technical details

* System: darwin
* Nix version: 1.11.8
* Nixpkgs version: 17.09pre105126.efe12d6658

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24852
