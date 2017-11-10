From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Fri, 10 Nov 2017 14:47:43 +0000
Message-ID: <31182.rc150252532@nixpkgs.nixlore.dev>
In-Reply-To: <31182.rc150210895@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev> <31182.rc150210895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#discussion_r150252532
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

I would keep the error message generic to keep the code simple:

```
No permission to create username spaces as unprivileged user.
Please make sure that the kernel has usernamespace support enabled (`CONFIG_USER_NS=y`)
and is enabled for unprivileged users (sysctl -w kernel.unprivileged_userns_clone=1).
```

Distributions should have enough documentation on how to persist sysctl configuration and installing different kernels and we would most likely not keep the information in our code base up-to-date.
