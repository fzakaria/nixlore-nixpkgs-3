From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echoip: Init at unstable-2018-11-20
Date: Sun, 25 Nov 2018 23:22:26 +0000
Message-ID: <50965.rc236095823@nixpkgs.nixlore.dev>
In-Reply-To: <50965.rc236094987@nixpkgs.nixlore.dev>
References: <50965@nixpkgs.nixlore.dev> <50965.rc236094987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50965#discussion_r236095823
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/echoip/default.nix b/pkgs/servers/echoip/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mpolden";
> +    repo = "echoip";
> +    rev = "4bfaf671b9f75a7b2b37543b2991401cbf57f1f0";
> +    sha256 = "0n5d9i8cc5lqgy5apqd3zhyl3h1xjacf612z8xpvbm75jnllcvxy";
> +  };
> +
> +  goDeps = ./deps.nix;

I discovered https://github.com/adisbladis/vgo2nix and replaced the `deps.nix` by the one generated, so no need for this anymore I assume.
