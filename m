From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Fri, 03 Nov 2017 17:18:52 +0000
Message-ID: <31182.rc148843839@nixpkgs.nixlore.dev>
In-Reply-To: <31182.rc148810445@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev> <31182.rc148810445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#discussion_r148843839
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -0,0 +1,181 @@
> [...]
> +
> +    argv++;
> +
> +    if (execvpe(argv[0], argv, env_build(env_whitelist, LEN(env_whitelist))) == -1)
> +      errorf(EX_OSERR, "execvpe");
> +  }
> +
> +  while (wait(NULL) > 0);

Thanks, now doing that.

I've added signal handling code but no `SIGSTOP` handling (so no `WUNTRACED` flag). I don't think that is the right thing to do here because it means that sending `SIGCONT` to child process without repeating it to parent would result in parent being suspended indefinitely.
