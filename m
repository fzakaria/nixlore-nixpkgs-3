From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Sat, 05 Oct 2019 05:07:11 +0000
Message-ID: <70372.rc331733095@nixpkgs.nixlore.dev>
In-Reply-To: <70372.rc331696164@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.rc331696164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r331733095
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

Adding all of the superfluous empty strings/lists is kind of a habit of mine. The idea is, that if at some point in the future we'll add e.g a `prePatch` that will always be set, the diff is going to be much clearer.
