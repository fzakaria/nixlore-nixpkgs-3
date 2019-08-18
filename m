From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cadvisor: allow passing custom arguments
Date: Sun, 18 Aug 2019 22:56:42 +0000
Message-ID: <66855.rc315006125@nixpkgs.nixlore.dev>
In-Reply-To: <66855.patch.944a3a0dfc9c@nixpkgs.nixlore.dev>
References: <66855@nixpkgs.nixlore.dev> <66855.patch.944a3a0dfc9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66855#discussion_r315006125
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cadvisor.nix b/nixos/modules/services/monitoring/cadvisor.nix
> @@ -84,6 +84,16 @@ in {
> [...]
> +
> +      extraOptions = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        description = ''
> +          Additional cadvisor options.
> +          
> +          See https://github.com/google/cadvisor/blob/master/docs/runtime_options.md for available options.

Needs the <link xlink:href="https://example.com"/> incantation
