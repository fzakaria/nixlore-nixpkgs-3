From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: rewrite on top of GLib
Date: Fri, 29 Dec 2017 07:33:17 +0000
Message-ID: <33139.rc159032391@nixpkgs.nixlore.dev>
In-Reply-To: <33139.rc159025961@nixpkgs.nixlore.dev>
References: <33139@nixpkgs.nixlore.dev> <33139.rc159025961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33139#discussion_r159032391
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
> @@ -0,0 +1,145 @@
> [...]
> +      g_perror("nftw");
> +
> +    if (WIFEXITED(status))
> +      return WEXITSTATUS(status);
> +
> +    else if (WIFSIGNALED(status))
> +      kill(getpid(), WTERMSIG(status));
> +  }

You are right, it's better to return 1 in this case. I've added it, see https://github.com/NixOS/nixpkgs/pull/33139/commits/ac40a57cea695493e0da2b91530688ea2da4f240.
