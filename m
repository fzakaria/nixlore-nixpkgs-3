From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Make it easy to add system-wide custom channels.
Date: Sun, 12 Apr 2015 22:18:44 +0000
Message-ID: <7349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7349
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very useful if you want to distribute channels (and thus expressions as well) in a similar fashion to Debians APT sources (or PPAs or whatnot).

So, for example if you have a channel with some additional functions or packages, you simply add that channel with:
``` shell-session
$ sudo nix-channel --add https://example.com/my-nifty-channel foo
```
And you can access that channel using `<foo>`, for example in your configuration.nix:
``` nix
{
  imports = [ <foo/modules/shiny-little-module> ];
  environment.systemPackages = with import <foo/pkgs> {}; [ bar blah ];
  services.udev.extraRules = import <foo/lib/udev/mkrule.nix> {
    kernel = "eth*";
    attr.address = "00:1D:60:B9:6D:4F";
    name = "my_fast_network_card";
  };
}
```
Within nixpkgs, we shouldn't have `<nixos>` used anywhere anymore, so we shouldn't get into conflicts.

Cc: @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7349
base-commit: cebf5894625d41eb7332ee69fdd798f407093ba5
