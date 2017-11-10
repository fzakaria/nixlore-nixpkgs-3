From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Fri, 10 Nov 2017 12:30:01 +0000
Message-ID: <31182.rc150223516@nixpkgs.nixlore.dev>
In-Reply-To: <31182.rc150210895@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev> <31182.rc150210895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#discussion_r150223516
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

Thank you, good catch. Also Arch Linux has it disabled by default in kernel (requires `linux-userns` kernel from AUR), but Debian variants should be OK. Do you think it's appropriate to check for distro-specific files (like `/etc/redhat-release`) and print distro-specific instructions?
