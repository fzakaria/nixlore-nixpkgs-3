From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby packages installed in system env step on each other
Date: Tue, 20 Sep 2016 08:39:25 +0000
Message-ID: <18778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18778
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing 2 packages (bundler and fpm as examples) based on `bundlerEnv` using `environment.systemPackages` causes collisions:

```
collision between `/nix/store/3f7pwjkb60jad1ybfj4nn5iz5z3s2521-fpm-1.6.2/lib/ruby/gems/2.3.1/gems/bundler-1.13.1/man/bundle.ronn' and `/nix/store/mm3j1v194vlis0w4dm3g6ri1rcnb9lb6-bundler-1.13.1/lib/ruby/gems/2.3.1/gems/bundler-1.13.1/man/bundle.ronn'
collision between `/nix/store/3f7pwjkb60jad1ybfj4nn5iz5z3s2521-fpm-1.6.2/lib/ruby/gems/2.3.1/gems/bundler-1.13.1/man/gemfile.5.ronn' and `/nix/store/mm3j1v194vlis0w4dm3g6ri1rcnb9lb6-bundler-1.13.1/lib/ruby/gems/2.3.1/gems/bundler-1.13.1/man/gemfile.5.ronn'
collision between `/nix/store/3f7pwjkb60jad1ybfj4nn5iz5z3s2521-fpm-1.6.2/lib/ruby/gems/2.3.1/gems/bundler-1.13.1/man/index.txt' and `/nix/store/mm3j1v194vlis0w4dm3g6ri1rcnb9lb6-bundler-1.13.1/lib/ruby/gems/2.3.1/gems/bundler-1.13.1/man/index.txt'
```
### Steps to reproduce

Contents of `ruby.nix`:

``` nix
{ pkgs, ... }:

{
  nix.useSandbox = true;

  boot = {
    kernelPackages = pkgs.linuxPackages_4_6;
  };

  environment.systemPackages = with pkgs; [
    bundler
    fpm
  ];

  users = {
    mutableUsers = false;

    extraUsers = {
      root = {
        password = "root";
      };
    };
  };
}
```

Then run

``` shell
nixos-rebuild build-vm -I nixos-config=./ruby.nix
```

Cc: @cstrahan @svanderburg 
## Technical details
- NixOS: 17.03.git.6ee876aM (Gorilla)
- Nix: nix-env (Nix) 1.11.4
- nixpkgs: 16.09pre89269.8512747

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18778
