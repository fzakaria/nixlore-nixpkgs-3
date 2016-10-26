From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fail loudly when importing pkgs.lib inside the module system
Date: Wed, 26 Oct 2016 15:38:02 +0000
Message-ID: <19899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19899
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was completely stumped for a while when I had a module that did something like:

``` nix
{ pkgs, config, ... }:

let
  cfg = config.mystuff;
in {
  options.mystuff.enable = woof {};
  config = pkgs.lib.mkIf cfg.enable {
    blah = "you get the idea";
  };
}
```

Because you get an infinite recursion in that case. If instead, you import `lib` at the top instead of using `pkgs.lib`, all is well, presumably because of someone untangling the terrifying lazy knot in the module system.

I propose that when the module system passes `pkgs` into modules, it should override `lib` on it to say something like `error "Using pkgs.lib in modules is error-prone and can lead to subtle headaches. Pass lib into your module instead."`

cc @nbp @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19899
