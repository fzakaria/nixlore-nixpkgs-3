From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Mon, 22 Apr 2019 23:04:27 +0000
Message-ID: <55413.rc277467636@nixpkgs.nixlore.dev>
In-Reply-To: <55413@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277467636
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

Oh boy, this list of options is a bit too big for my taste. This is exactly the kind of thing I'm hoping to prevent with NixOS/rfcs#42.

Oh and actually these options guarded on version numbers are very bad. I think this might lead to infinite recursion if people add an overlay for bitwarden_rs.
