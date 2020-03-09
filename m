From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gerrit: init
Date: Mon, 09 Mar 2020 12:12:02 +0000
Message-ID: <82137.rc389621251@nixpkgs.nixlore.dev>
In-Reply-To: <82137.rc389605986@nixpkgs.nixlore.dev>
References: <82137@nixpkgs.nixlore.dev> <82137.rc389605986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82137#discussion_r389621251
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gerrit.nix b/nixos/modules/services/misc/gerrit.nix
> @@ -0,0 +1,158 @@
> [...]
> +          "http://review.example.com/" or "http://example.com:8080/gerrit/" so 
> +          Gerrit can output links that point back to itself.
> +        '';
> +      };
> +
> +      listenAddress = mkOption {
> +        type = types.str;
> +        default = "0.0.0.0:80";

It depends on your setup. The machine might be forwarded from an internal or external load-balancer. This is up to the user really.

The default when installing gerrit is  `*:8080`
