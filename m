From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkAliasOptionModule doesn't work if the newly created option doesn't have any definitions
Date: Wed, 21 Aug 2019 14:39:37 +0000
Message-ID: <63693.c523487232@nixpkgs.nixlore.dev>
In-Reply-To: <63693@nixpkgs.nixlore.dev>
References: <63693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63693#issuecomment-523487232
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @nbp means a scenario like this, first we have a single option `foo` of type `int`:
```nix
{
  options.foo = mkOption { type = types.int; };
}
```

Then at some point we introduce `bar` which replaces foo, but newly also allows `null`:
```nix
{
  imports = [ (mkAliasOptionModule [ "foo" ] [ "bar" ]) ];
  options.bar = mkOption { type = types.nullOr types.int; };
}
```

The code that used `foo` previously expected it to be of type `int`, but now that the value of `bar` gets mirrored to `foo`, it suddenly can be `null` as well, which it maybe can't handle.

So essentially we should disallow referring to the old option entirely, such that all modules have to switch to the non-renamed/non-aliased one instead.
