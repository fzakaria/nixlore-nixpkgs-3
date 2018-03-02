From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim fails to install
Date: Fri, 02 Mar 2018 00:50:10 +0000
Message-ID: <36195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36195
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Neovim fails to install

```
$ nix-shell -p neovim
these derivations will be built:
  /nix/store/lv4khjybbjhh4dgzbjg2xk3bgrgiw4za-neovim-ruby-env.drv
  /nix/store/0m56d86bnxil80l808dz7a8dsc9xq6xb-neovim.drv
building path(s) ‘/nix/store/hnr5cvavqcd12iiclcpqy2vvwz2pry7d-neovim-ruby-env’
created 16 symlinks in user environment
ln: failed to create symbolic link '/nix/store/hnr5cvavqcd12iiclcpqy2vvwz2pry7d-neovim-ruby-env/bin/bundle': File exists
builder for ‘/nix/store/lv4khjybbjhh4dgzbjg2xk3bgrgiw4za-neovim-ruby-env.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/0m56d86bnxil80l808dz7a8dsc9xq6xb-neovim.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0m56d86bnxil80l808dz7a8dsc9xq6xb-neovim.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

### Steps to reproduce
Use unstable channel, and then `nix-shell -p neovim`


## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.20, NixOS, 18.03pre129076.831ef4756e3 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(srid): `""`
 - channels(root): `"nixpkgs-unstable-18.03pre129991.3265226fec3, nixos-18.03pre129076.831ef4756e3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36195
