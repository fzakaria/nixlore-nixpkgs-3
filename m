From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Thu, 20 Feb 2020 01:11:21 +0000
Message-ID: <80447.rc381637434@nixpkgs.nixlore.dev>
In-Reply-To: <80447@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r381637434
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -109,7 +109,34 @@ in
> [...]
> +          options = {
> +            name = mkOption {
> +              type = types.str;
> +              description = ''
> +                Name of the database to create.
> +              '';
> +            };
> +            lc_collate = mkOption {

I'm not a fan of these options. I think `ensure` is in general a "bad word" for a declarative tool like NixOS. I think Nix isn't a good tool for this type of mechanism. @aanderse and @flokli and I have talked in the past about supporting this in a way similar to the "users" support (mutableUsers / creation / deletion as needed.)

In particular, I'm uncomfortable with these `lc_collate` and `lc_ctype` options because they are not declarative, and don't _ensure_ these databases _are_ as specified. In other words, this is creating a type of untracked state where the configuration.nix is lying about the system, something I think we should try hard to avoid.

Concretely, these two systems will end up in different states, something NixOS typically tries very hard to not do:

```
+ ensureDatabases.foo.lc_collate = "foo";
$ nixos-rebuild switch
- ensureDatabases.foo.lc_collate = "foo";
+ ensureDatabases.foo.lc_collate = "bar";
$ nixos-rebuild switch
```


```
+ ensureDatabases.foo.lc_collate = "bar";
$ nixos-rebuild switch
```

I would prefer to not see this part of this PR merge.
