From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: rewrite on top of GLib
Date: Fri, 29 Dec 2017 05:16:39 +0000
Message-ID: <33139.rc159025961@nixpkgs.nixlore.dev>
In-Reply-To: <33139.patch.4b1cf5afb8d2@nixpkgs.nixlore.dev>
References: <33139@nixpkgs.nixlore.dev> <33139.patch.4b1cf5afb8d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33139#discussion_r159025961
X-GitHub-Login: orivej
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

It is not obvious that the equivalent of `return EX_OSERR;` of the old version is unneeded in the new version: the signal that terminated the child process may be ignored by default and not terminate chrootenv.
