From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Fri, 10 Nov 2017 11:18:38 +0000
Message-ID: <31182.rc150210895@nixpkgs.nixlore.dev>
In-Reply-To: <31182.patch.438fb59e6f98@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev> <31182.patch.438fb59e6f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#discussion_r150210895
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -0,0 +1,182 @@
> [...]
> +      // don't propagate to the parent mount namespace.
> +      if (mount(NULL, "/", NULL, MS_REC | MS_SLAVE, NULL) < 0)
> +        errorf(EX_OSERR, "mount");
> +    } else {
> +      // Create new mount and user namespaces. CLONE_NEWUSER
> +      // requires a program to be non-threaded.
> +      if (unshare(CLONE_NEWNS | CLONE_NEWUSER) < 0)
> +        errorf(EX_OSERR, "unshare");

`unshare` as user is not allowed on all linux distributions by default. On redhat and clones, it is required to set `kernel.unprivileged_userns_clone = 1`. Maybe the error message can reflect that if the return value of `unshare` is EPERM.
