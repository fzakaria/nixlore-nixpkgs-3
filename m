From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Fri, 10 Nov 2017 20:18:05 +0000
Message-ID: <31182.rc150328735@nixpkgs.nixlore.dev>
In-Reply-To: <31182.rc150210895@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev> <31182.rc150210895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#discussion_r150328735
X-GitHub-Login: lukateras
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

@abbradar, @Mic92: Got you. Hope they enable it by default at some point (and old kernels will be phased out of use), but for now going to print what you've suggested, supplemented by `sysctl` instructions if `/proc/sys/kernel/unprivileged_userns_clone` is present.

Arch Linux should have adopted this patch instead of disabling the option entirely...
