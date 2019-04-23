From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 03:26:30 +0000
Message-ID: <55413.rc277507015@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc277467636@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc277467636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277507015
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwaren_rs/default.nix b/nixos/modules/services/security/bitwaren_rs/default.nix
> @@ -0,0 +1,540 @@
> [...]
> +      type = nullOr bool;
> +      default = null;
> +      example = false;
> +      description = ''
> +        Whether to disable the use of an admin token.
> +      '';
> +    };
> +  }

Given that people would have to write their own services to use the packages, I thought it would be best to at least try to see how much effort changing it would be. Does the modified module match with what you intended with the RFC? I am not confident about the `enableWebVault`, `enableWebsocket`, and `dataFolder` options, whether they should be options or part of the config option.
