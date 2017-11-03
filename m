From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Fri, 03 Nov 2017 15:02:30 +0000
Message-ID: <31182.rc148807045@nixpkgs.nixlore.dev>
In-Reply-To: <31182.patch.438fb59e6f98@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev> <31182.patch.438fb59e6f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#discussion_r148807045
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -0,0 +1,181 @@
> [...]
> +      unshare(CLONE_NEWNS);
> +      // Mark all mounted filesystems as slave so changes
> +      // don't propagate to the parent mount namespace.
> +      mount(NULL, "/", NULL, MS_REC | MS_SLAVE, NULL);
> +    } else {
> +      // Create new mount and user namespaces. CLONE_NEWUSER
> +      // requires a program to be non-threaded.
> +      unshare(CLONE_NEWNS | CLONE_NEWUSER);

Needs to check result.
