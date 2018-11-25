From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echoip: Init at unstable-2018-11-20
Date: Sun, 25 Nov 2018 23:03:23 +0000
Message-ID: <50965.rc236094987@nixpkgs.nixlore.dev>
In-Reply-To: <50965.patch.ce22ec59c79a@nixpkgs.nixlore.dev>
References: <50965@nixpkgs.nixlore.dev> <50965.patch.ce22ec59c79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50965#discussion_r236094987
X-GitHub-Login: worldofpeace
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

Can you add a comment here stating that this file needs special care? Mostly for the reasons outlined in the OP.
