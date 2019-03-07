From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim fails to build since Luarocks update
Date: Thu, 07 Mar 2019 19:53:16 +0000
Message-ID: <57043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57043
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ever since c37b8925ba6d1b23a892f99b8634c5b5f51f1688 neovim will no longer build. It seems like the new luarocks is causing collisions between files in different Lua libraries.

## Steps to reproduce

```
% nix-build --no-out-link . -A neovim 
these derivations will be built:
  /nix/store/zc4kihxjkw4qamzwsmnnv7y6hhw5j2vy-luajit-2.1.0-beta3-env.drv
  /nix/store/7k355sj7ac15s4xmy6s3rcha8b1qnilm-neovim-unwrapped-0.3.4.drv
  /nix/store/yf534cxabxhv4b7hxa4hnb7nin7723sk-neovim-0.3.4.drv
building '/nix/store/zc4kihxjkw4qamzwsmnnv7y6hhw5j2vy-luajit-2.1.0-beta3-env.drv'...
collision between `/nix/store/93nrv52q18jg4rjh1mgf5qa95343kiw0-lua5.1-luabitop-1.0.2-3/lib/luarocks/rocks-5.1/manifest' and `/nix/store/h36cdwxcimzc2wcvwlwib2gw0m31bn1y-lua5.1-mpack-1.0.7-0/lib/luarocks/rocks-5.1/manifest'
builder for '/nix/store/zc4kihxjkw4qamzwsmnnv7y6hhw5j2vy-luajit-2.1.0-beta3-env.drv' failed with exit code 25
cannot build derivation '/nix/store/7k355sj7ac15s4xmy6s3rcha8b1qnilm-neovim-unwrapped-0.3.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yf534cxabxhv4b7hxa4hnb7nin7723sk-neovim-0.3.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/yf534cxabxhv4b7hxa4hnb7nin7723sk-neovim-0.3.4.drv' failed
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.103, NixOS, 19.09pre-git (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre6631_e58a7144`
 - channels(ardaxi): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/ardaxi/projects/nixpkgs`
```

/cc @teto

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57043
