From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: rewrite on top of GLib
Date: Fri, 29 Dec 2017 05:18:30 +0000
Message-ID: <33139.rc159026052@nixpkgs.nixlore.dev>
In-Reply-To: <33139.rc159025961@nixpkgs.nixlore.dev>
References: <33139@nixpkgs.nixlore.dev> <33139.rc159025961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33139#discussion_r159026052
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

If signal is ignored, chrootenv will return 0. This seems to be logical behavior.
