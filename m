From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Disable hugepages for redis via sysctl and not via a systemd-oneshot
Date: Wed, 06 Nov 2019 21:45:36 +0000
Message-ID: <71584.rc343344414@nixpkgs.nixlore.dev>
In-Reply-To: <71584.rc343319897@nixpkgs.nixlore.dev>
References: <71584@nixpkgs.nixlore.dev> <71584.rc343319897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71584#discussion_r343344414
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -186,9 +186,9 @@ in
> [...]
>    config = mkIf config.services.redis.enable {
>  
> -    boot.kernel.sysctl = mkIf cfg.vmOverCommit {
> -      "vm.overcommit_memory" = "1";
> -    };
> +    boot.kernel.sysctl = {
> +      "vm.nr_hugepages" = "0";
> +    } // mkIf cfg.vmOverCommit { "vm.overcommit_memory" = "1"; };

Nix module system uses `_type` attributes to tag attribute sets:

```nix
nix-repl> lib.mkIf false { foo = 1; }
{ _type = "if"; condition = false; content = { ... }; }
```

So if you merge it into a different attribute:

```nix
nix-repl> { bar = 5; } // lib.mkIf false { foo = 1; }
{ _type = "if"; bar = 5; condition = false; content = { ... }; }
```

the bar will not be properly merged into `content` attribute, which the module attribute actually uses in the result.

We really need [nixos-pills](https://github.com/NixOS/nix-pills/issues/120).
