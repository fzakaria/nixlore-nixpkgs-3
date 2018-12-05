From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: create new service
Date: Wed, 05 Dec 2018 01:43:19 +0000
Message-ID: <51306.rc238905449@nixpkgs.nixlore.dev>
In-Reply-To: <51306.rc238550103@nixpkgs.nixlore.dev>
References: <51306@nixpkgs.nixlore.dev> <51306.rc238550103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51306#discussion_r238905449
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,221 @@
> [...]
> +      enable = mkEnableOption "CockroachDB Server";
> +
> +      listen = addressOption "intra-cluster communication" 26257;
> +
> +      http = addressOption "http-based Admin UI" 8080;
> +
> +      locality = mkOption {
> +        type = types.nullOr types.str;

Okay, agreed, my example wasn't a particular good one, so maybe it would make sense to wait until the first user comes along and has a use-case for this.

If you want to make the attribute set non-mergeable, you can just use the `mergeOneOption` merge function, like this:
```nix
{ lib, ... }:

let
  inherit (lib) types;
in {
  imports = [
    { foo.bar = "xxx"; }
    { foo.xxx = "yyy"; }
  ];

  options.foo = lib.mkOption {
    type = (types.attrsOf types.str) // {
      merge = lib.mergeOneOption;
    };
    default = {};
    description = "foo";
  };
}
```
Output of evaluation:
```sh-session
$ nix-instantiate --eval '<nixpkgs/nixos>' --arg configuration /path/to/above/file.nix -A config.foo
error: The unique option `foo' is defined multiple times, in `/home/aszlig/mergey.nix' and `/home/aszlig/mergey.nix'.
(use '--show-trace' to show detailed location information)
$
```
