From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Tue, 08 Oct 2019 07:41:45 +0000
Message-ID: <70372.rc332372176@nixpkgs.nixlore.dev>
In-Reply-To: <70372.rc331696164@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.rc331696164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r332372176
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gaia/default.nix b/pkgs/development/libraries/gaia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    owner = "MTG";
> +    repo = "gaia";
> +    rev = "v${version}";
> +    sha256 = "12jxb354s2dblr2ghnl3w05m23jgzvrrgywfj8jaa32j3gw48fv2";
> +  };
> +
> +  # Fix installation error when waf tries to put files in /etc/
> +  prePatch = ''

> as long we don't have a code style guide that explicitly bans this I'm fine.

I wonder whether `nix-fmt` will handle this when the day comes and it'll work in production..

I hope it's OK with you that I'll mark this as resolved although no change was done. I wouldn't mind that much changing it if another reviewer will say he doesn't like it.
