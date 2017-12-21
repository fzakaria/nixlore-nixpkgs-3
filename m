From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Thu, 21 Dec 2017 02:20:19 +0000
Message-ID: <32899.rc158184407@nixpkgs.nixlore.dev>
In-Reply-To: <32899.rc158159506@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.rc158159506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158184407
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -20,56 +21,112 @@
> [...]
> -      errorf(EX_IOERR, "mkdir");
> +    if (isdir(prefix_dirent_path)) {
> +      bind(prefix_dirent_path, prefix_dirent->d_name);
> +    } else {
> +      char *host_target = strjoin("host/", prefix_dirent->d_name);
> +
> +      if (symlink(host_target, prefix_dirent->d_name) < 0)
> +        errorf(EX_IOERR, "symlink");

I think this should be handled by exit, not manually. Directories, files and memory are handled by default, and if there's something that is not handled in a larger program, `atexit` callback should be used.
