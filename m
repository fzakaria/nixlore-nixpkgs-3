From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 01:15:17 +0000
Message-ID: <55413.rc277489321@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc277467636@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc277467636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277489321
X-GitHub-Login: infinisil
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

I'd be fine with merging the package additions. 

The approach in the RFC has been implemented in at least 2 NixOS modules already (one of them by me), see https://github.com/Infinisil/rfcs/blob/config-option/rfcs/0042-config-option.md#previous-implementations. I'm trying to get it along as fast as possible, but it's hard because most people don't always have time to review it. I'm holding back from merging PR's that go too strongly against the RFC for the time being, because once introduced, options can't really be removed.
