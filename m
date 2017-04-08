From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature request] Extensible submodules
Date: Sat, 08 Apr 2017 01:14:45 +0000
Message-ID: <24653.c292684727@nixpkgs.nixlore.dev>
In-Reply-To: <24653@nixpkgs.nixlore.dev>
References: <24653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24653#issuecomment-292684727
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correct, but I think this remark is even more obsolete as it is refering to types.optionSet, that is the submodules ancestor and also obsolete :)

submodules are not obsolete, and is the only proper way to nest options.

> But I'd like to add local option [...] Currently I see no way to do this except patching nixpkgs/nixos subtree.

Submodules are extensible. The `filesystems.*.<option>` are not all defined in the same files.  They can also be defined locally without modifying NixOS.
```nix
{ lib, ... }:
with lib;
{
  options = {
    services.nginx.virtualHosts = mkOption {
      type = types.attrsOf (types.submodule ({ ... }: {
        options = {
          locations = mkOption {
            type = types.attrsOf (types.submodule ({ config, ... }: {
              options = {
                tomcatProxy = mkOption { type = types.bool; };
              };
              config = {
                extraConfig = "tomcat-proxy ${if config.tcomcatProxy then "true" else "false"}";
              };
            }));
          };
        };
      }));
    };
}
```
