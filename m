From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redshift: allow using geoclue2 as the location provider
Date: Sat, 21 Oct 2017 10:25:32 +0000
Message-ID: <30634.rc146102381@nixpkgs.nixlore.dev>
In-Reply-To: <30634.patch.45ad182e403b@nixpkgs.nixlore.dev>
References: <30634@nixpkgs.nixlore.dev> <30634.patch.45ad182e403b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30634#discussion_r146102381
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -19,18 +19,31 @@ in {
> [...]
> +    };
> +
> +    provider = mkOption {
> +      type = types.str;
> +      default = "manual";
> +      description = ''
> +        The location provider to use for determining your location. Set to
> +        <literal>manual</literal> if you are providing latitude/longitude.

Also mention `geoclue2` as supported.

I suggest it's `enum` type of what we support since each provider needs extra Nix configuration.
