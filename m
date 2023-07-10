From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Mon, 10 Jul 2023 15:18:32 +0000
Message-ID: <81460.rc1258425652@nixpkgs.nixlore.dev>
In-Reply-To: <81460.patch.1869818c57d9@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev> <81460.patch.1869818c57d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#discussion_r1258425652
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -5,10 +5,83 @@ with lib;
> [...]
> +        ++ map (sec_plain nix_def)
> +          [  "statistics" "database" ]
> +        ++ map (sec_list_fa "id" nix_def)
> +          [ "keystore" "key" "remote" "acl" "submission" "policy" "template" ]
> +        ++ [ (sec_list_fa "domain" nix_def "zone") ]
> +        ++ [ (sec_plain nix_def "include") ]
> +      );
> +      #FIXME: check that no other attributes are present? (silently omitted ATM)

That means, that unhandled sections in `cfg.settings` will just not end up in the config and there won't be any feedback about it either. That's pretty bad UX.
