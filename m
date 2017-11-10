From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Fri, 10 Nov 2017 14:53:07 +0000
Message-ID: <31182.rc150253831@nixpkgs.nixlore.dev>
In-Reply-To: <31182.rc150210895@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev> <31182.rc150210895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#discussion_r150253831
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

The problem is that `kernel.unprivileged_userns_clone` isn't in Torvalds' tree and most likely in some RHEL-specific patch on top of it:

```
$ find /proc/sys/kernel -name unprivileged_\*
/proc/sys/kernel/unprivileged_bpf_disabled
/proc/sys/kernel/unprivileged_userns_apparmor_policy
```

I guess I'll stat `/proc/sys/kernel/unprivileged_userns_clone` and if it exists, print that it should be enabled.
