From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Mon, 07 Oct 2019 04:08:10 +0000
Message-ID: <70372.rc331839940@nixpkgs.nixlore.dev>
In-Reply-To: <70372.rc331696164@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.rc331696164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r331839940
X-GitHub-Login: aszlig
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

Well, I beg to differ, because while it avoids one line in the diff, it makes the code harder to read and I tend to prefer avoiding the latter, but anyway, it's just a matter of personal preference and as long we don't have a code style guide that explicitly bans this I'm fine.

**Edit:** As a side note, I'd also prefer to have something like [`$`](https://hackage.haskell.org/package/base-4.12.0.0/docs/Prelude.html#v:-36-) and [`.`](https://hackage.haskell.org/package/base-4.12.0.0/docs/Prelude.html#v:.) from Haskell to get rid of a few more parentheses, but I guess then we're getting out of "easy to read" (for non-Haskellers) territory :smile:
