From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: add HiddenServiceVersion option
Date: Fri, 23 Nov 2018 20:54:06 +0000
Message-ID: <50950.rc236017455@nixpkgs.nixlore.dev>
In-Reply-To: <50950.rc236016813@nixpkgs.nixlore.dev>
References: <50950@nixpkgs.nixlore.dev> <50950.rc236016813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50950#discussion_r236017455
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -667,6 +668,12 @@ in
>                   };
>                 }));
>               };
> +
> +             version = mkOption {
> +               default = null;
> +               description = "Rendezvous service descriptor version to publish for the hidden service. Currently, versions 2 and 3 are supported. (Default: 2)";
> +               type = types.nullOr (types.addCheck types.int (x: x == 2 || x == 3));

Makes sense. Done.
