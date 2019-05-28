From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support nested user chrootenv environments
Date: Tue, 28 May 2019 07:49:41 +0000
Message-ID: <61740.rc287970209@nixpkgs.nixlore.dev>
In-Reply-To: <61740.patch.06f27dc2e932@nixpkgs.nixlore.dev>
References: <61740@nixpkgs.nixlore.dev> <61740.patch.06f27dc2e932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61740#discussion_r287970209
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
> @@ -18,17 +18,34 @@
> [...]
>  #include <sys/types.h>
>  #include <sys/wait.h>
> +#include <sys/syscall.h>
> 
> -const gchar *bind_blacklist[] = {"bin", "etc", "host", "usr", "lib", "lib64", "lib32", "sbin", NULL};
> +const gchar *bind_blacklist[] = {"bin", "etc", "host", "real-host", "usr", "lib", "lib64", "lib32", "sbin", NULL};
> +
> +int pivot_root(const char *new_root, const char *put_old) {

Weird that glibc doesn't provide a wrapper for this syscall.
