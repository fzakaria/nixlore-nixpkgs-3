From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Wed, 08 Aug 2018 12:57:27 +0000
Message-ID: <44601.c411395668@nixpkgs.nixlore.dev>
In-Reply-To: <44601@nixpkgs.nixlore.dev>
References: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-411395668
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp regarding your first suggestion:

> a simpler alternative is to add an overlay to add the set of packages out of which compatible packages can be extracted, such as `pkgs.ihaskellPkgs.*` or `pkgs.xmonadPkgs.*`

The problem with this approach is that you make the user responsible for choosing the correct package set which is error prone. For example say a users defines the following configuration:

```nix
{ pkgs, ... }: {
   services.postgresql.package = pkgs.postgresql10;
   services.postgresql.extraPlugins = [ pkgs.postgis ];
}
```

This will crash the PostgreSQL server because the `postgis` extension is compiled against a version of `postgresql` which is different than `postgresql10`. Currently our users are supposed to fix this by overriding the extension with the PostgreSQL package in use:

```nix
{ pkgs, ... }: {
   services.postgresql.package = pkgs.postgresql10;
   services.postgresql.extraPlugins = [ 
    (pkgs.postgis.override { postgresql = pkgs.postgresql10; }) 
  ];
}
```

We shouldn't require our users to go to this trouble. In https://github.com/NixOS/nixpkgs/pull/38698 @thoughtpolice proposes to fix this by having users specify the following:

```nix
{ pkgs, ... }: {
   services.postgresql.packages = pkgs.postgresql10Packages;
   services.postgresql.plugins = ps: [ ps.postgis ];
}
```



The postgresql module will then take care of applying the plugins function to the choosen postgresql package set. This approach is more safe and it will become extensible by typing the option with `selectorFunction` or `functionTo`.

Difficulty argument
----------------------

Regarding your argument that functions are too hard to use for regular NixOS users, aren't we already requiring that users understand functions by having them write configurations like: 

```nix
{ pkgs, ... }: { ... }
```

Also having good documentation helps a lot with overcoming this problem. IMHO @thoughtpolice did a good job with this in the [documentation of `services.postgresql.plugins`](https://github.com/NixOS/nixpkgs/blob/2a3d44aeaca886c2d61187d52a66a094840258ba/nixos/modules/services/databases/postgresql.xml#L103:L141).

Alternative
--------------

A potential alternative which doesn't use functions can look like this:

```nix
{ pkgs, ... }: {
   services.postgresql.packages = pkgs.postgresql10Packages;
   services.postgresql.plugins = [ "postgis" ];
}
```

So instead of using a function that selects a list of attributes we use a list of strings instead. The strings will denote the names of attributes which the module will then select out of the correct package set.

In one way this will be safer since we can't accidentally return an attribute from a set different than the input set. Note that we [make this error in the xmonad test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/xmonad.nix#L14).

I do wonder what kind of error messages users will get when they misspell an attribute name: 
`[ "postgresqk" ]` and if this is worse than the error we get when using a function: 
`ps: [ ps.postgresqk ]`...

@nbp @thoughtpolice do you see any problems with this approach?
