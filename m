From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Wed, 20 Dec 2017 23:06:22 +0000
Message-ID: <32899.rc158159506@nixpkgs.nixlore.dev>
In-Reply-To: <32899.patch.08156be32705@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.patch.08156be32705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158159506
X-GitHub-Login: Mic92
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

Directory is not closed and memory is not freed in error case.
