From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redshift: allow using geoclue2 as the location provider
Date: Sat, 21 Oct 2017 17:40:08 +0000
Message-ID: <30634.rc146110954@nixpkgs.nixlore.dev>
In-Reply-To: <30634.rc146102381@nixpkgs.nixlore.dev>
References: <30634@nixpkgs.nixlore.dev> <30634.rc146102381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30634#discussion_r146110954
X-GitHub-Login: michaelpj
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

Yeah, the enum is better. Only the `manual` provider requires extra configuration, so I've kept that in the doc.
