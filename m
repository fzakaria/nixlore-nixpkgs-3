From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation changes have made undocumented, breaking changes to NixOS
Date: Fri, 07 Sep 2018 21:24:03 +0000
Message-ID: <46320.c419569605@nixpkgs.nixlore.dev>
In-Reply-To: <46320@nixpkgs.nixlore.dev>
References: <46320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46320#issuecomment-419569605
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that PR
```nix
{ pkgs, config, ... }:
let
  otherpgks = import <otherpkgs> {
    # ...
    inherit (config.nixpkgs) system;
  };
in { 
 # ...
}
```
will continue to work as long as you don't override `localSystem`.
```nix
{ pkgs, config, ... }:
let
  otherpgks = import <otherpkgs> {
    # ...
    inherit (config.nixpkgs) localSystem;
  };
in { 
 # ...
}
```
will always work, and thus is preferred.
