From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:24 +0000
Message-ID: <543514.rc4735857401@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857401
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065624.Prpp2lXfhksLDueOMt_Axzpb40hrBKwsSSWCCnqXHVw@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +        type = lib.types.listOf lib.types.str;
> +        default = [ ];
> +        example = [
> +          "--log-std"
> +          "--dev"
> +          "--no-prefix"
> +        ];
> +        description = "Extra flags passed to the openlist server command. Use this to pass CLI arguments such as `--debug`, `--dev`, `--no-prefix`, or `--force-bin-dir`.";

nit: `--log-std` is already passed unconditionally in `ExecStart`, so it can be removed from `example`.

```suggestion
        example = [
          "--dev"
          "--no-prefix"
        ];
        description = "Extra flags passed to the `OpenList server` command. Use this to pass CLI arguments such as `--debug`, `--dev`, `--no-prefix`, or `--force-bin-dir`.";
```
