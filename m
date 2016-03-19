From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Handle submodules for type "either"
Date: Sat, 19 Mar 2016 18:21:40 +0000
Message-ID: <14053.c198761346@nixpkgs.nixlore.dev>
In-Reply-To: <14053@nixpkgs.nixlore.dev>
References: <14053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14053#issuecomment-198761346
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp: And here again, I still don't understand what you mean by "changing the semantics", for example if I use something like this:

``` nix
{ lib, ... }:

{
  options = {
    foo = lib.mkOption {
      type = with lib.types; either str int;
      description = "foo";
    };
  };

  imports = lib.singleton { foo = 666; };

  config = {
    foo = "bar";
  };
}
```

I get an error as expected:

```
error: The option `foo' has conflicting definitions for type either, in `...' and `...'.
```
