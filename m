From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Sun, 25 Nov 2018 16:11:38 +0000
Message-ID: <50979.rc236079437@nixpkgs.nixlore.dev>
In-Reply-To: <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r236079437
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -18,73 +18,14 @@ in {
> [...]
> +    config = mkOption {
> +      type = types.attrs;
> +      default = {};
>        description = ''
> -        Your current latitude, between
> -        <literal>-90.0</literal> and <literal>90.0</literal>. Must be provided
> -        along with longitude.
> +        Configuration to give to redshift.

The description should be a lot longer, explain what this option does and how it can be used.
