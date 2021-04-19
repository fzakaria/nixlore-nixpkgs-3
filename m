From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override options of modules (documentation wanted)
Date: Mon, 19 Apr 2021 03:41:59 +0000
Message-ID: <16884.c822144458@nixpkgs.nixlore.dev>
In-Reply-To: <16884@nixpkgs.nixlore.dev>
References: <16884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16884#issuecomment-822144458
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solves a longstanding question I've had. It would be good to document this.

(Generally good to be thorough in that one documents creation, destruction, mutation..wait wasn't there an acronym for that? https://en.wikipedia.org/wiki/Create,_read,_update,_and_delete I guess - and do this for each orthogonal component.)

Here is an almost-minimal expression demonstrating this functionality:
```nix
#! /usr/bin/env nix-shell
#! nix-shell -i "nix-build -A etc" -p""
let
  modules = [ ({lib, ...}: {
    options.networking.firewall.enable = lib.mkOption {  
      apply = v: builtins.trace v v; # Should trace `false`
      };
    config.networking.firewall.enable = false;
    }) ];
in rec {
  result = import <nixpkgs/nixos/lib/eval-config.nix> { inherit modules; };
  inherit (result.config.system.build) etc;
  }
```
- [ ] But I don't know why this is in options.networking whereas with nbp's example it should be config.networking?

Combining this with a submodule (thanks @infinisil for the submodule example the other day), here is a demonstration adding some flags to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/pam.nix#L389 (observe the content of `/etc/pam.d/su`):
```nix
#! /usr/bin/env nix-shell
#! nix-shell -i "nix-build -A etc" -p""
let
  module = {lib, ...}: with lib // lib.types; {
    options.security.pam.services = mkOption {
      type = attrsOf (submodule ({...}: {
        options.text = mkOption {
          apply = v: builtins.replaceStrings [ "pam_unix.so" ] [ "pam_unix.so audit debug" ] v; 
          };
        }));     
      };
    };
in rec {
  result = import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ module ]; };
  etc = result.config.system.build.etc;
  }

```
- [ ] Though I'm now left with some questions on how this is supposed to work... what happens if you do this multiple times? (priority system like always?)
