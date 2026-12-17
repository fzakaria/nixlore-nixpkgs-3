From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Thu, 17 Dec 2026 22:41:37 +0000
Message-ID: <600960.rc4970257116@nixpkgs.nixlore.dev>
In-Reply-To: <600960.patch.bf80acdde8f6@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev> <600960.patch.bf80acdde8f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#discussion_r4970257116
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217224137.wJ4baP7TxbyV9Elx0Wz4UQwZVuRYjfFeLls_fkmfu-8@z>

> diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
> @@ -147,8 +147,8 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> -    assertions = (
> -      map
> +    assertions =
> +      (concatMap

This throws an eval error, it should stay `map`.

```suggestion
    assertions =
      (map
```

```
       … while evaluating the option `assertions':

       … while evaluating definitions from `/nix/store/axr1fdl4v8hs1nx3k8kfr399rvvcl8sn-nixpkgs-20261215.0e38b80-patched/nixos/modules/services/security/pocket-id.nix':

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: expected a list but found a set: { assertion = «thunk»; message = «thunk»; }
```

With `map` it evaluates to a value like this: `[ { assertion = ...; message = ...; } ... ]`.

The reason we are using `concatMap` below at `warnings`, is because each mapped item returns a list due to `lib.optional` which is either an empty list or a list with a single item. One possible value would be:
```nix
[ [ "`services.pocket-id.PUBLIC_APP_URL` is deprecated..." ] [ ] ... ]
```
which is a nested list, so we use `concatMap` to flatten it to:
```nix
[ "`services.pocket-id.PUBLIC_APP_URL` is deprecated..." ... ]
```
