From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Fri, 03 Nov 2017 15:36:03 +0000
Message-ID: <31182.rc148817397@nixpkgs.nixlore.dev>
In-Reply-To: <31182.rc148811801@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev> <31182.rc148811801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#discussion_r148817397
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -0,0 +1,181 @@
> [...]
> +{
> +  if (argc < 2) {
> +    fprintf(stderr, "Usage: %s command [arguments...]\n"
> +                    "Requires Linux kernel >= 3.19 with CONFIG_USER_NS.\n", argv[0]);
> +    exit(EX_USAGE);
> +  }
> +
> +  char *root = mkdtemp(strdup("/tmp/chrootenvXXXXXX"));

Stack allocation here causes segfault, `mkdtemp` template should be on the heap.
