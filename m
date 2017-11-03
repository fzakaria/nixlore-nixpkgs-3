From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Fri, 03 Nov 2017 15:13:33 +0000
Message-ID: <31182.rc148810445@nixpkgs.nixlore.dev>
In-Reply-To: <31182.patch.438fb59e6f98@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev> <31182.patch.438fb59e6f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#discussion_r148810445
X-GitHub-Login: Mic92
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

I would only wait for our child process here and exit with the same exit status:

I have here some code, I adapted from `nsenter`:
https://github.com/Mic92/nsattach/blob/master/nsattach.c#L376
