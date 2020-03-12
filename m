From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Thu, 12 Mar 2020 14:35:48 +0000
Message-ID: <80582.c598222585@nixpkgs.nixlore.dev>
In-Reply-To: <80582@nixpkgs.nixlore.dev>
References: <80582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582#issuecomment-598222585
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just gave implementing partially typed options a go. The basic use-case works, but the semantics of this implementation are inconsistent. The work is in this branch: https://github.com/Infinisil/nixpkgs/tree/partially-typed, and an example of using it:
```nix
{ pkgs, config, lib, ... }: with lib;
{
  options.foo = lib.mkOption {
    type = with types; types.partialSubmodule [ bool int ] ({ config, ... }: {
      options.bar = lib.mkOption {
        type = bool;
        default = false;
      };

      options.b = lib.mkOption {
        type = types.int;
        default = 0;
      };

      # Doesn't work
      config.test = mkIf config.bar "test";

      # Doesn't work
      config.a = config.baz;
    });
  };

  config.foo = {
    bar = true;
    baz = 10;
  };
}
```

I implemented it by writing a type that combines two other types (one of which is an `attrsOf` and the other a submodule), requiring that both type check, merging them both separately, then merging the results of both. This has the disadvantage that typed and untyped values can't interact with each other (as shown in the example above).

So I think a better approach to implement this would be to dynamically generate internal options for all untyped values that are specified, such that doing `baz = 10;` generates `options.baz = mkOption { type = types.int; internal = true; }; config.baz = 10;` and then merging that with the typed submodule in a single `evalModules` invocation.

I might give this a go too soon. If this would work well, it could simplify NixOS/rfcs#42 considerably.
