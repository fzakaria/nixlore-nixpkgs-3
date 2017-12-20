From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Wed, 20 Dec 2017 23:42:47 +0000
Message-ID: <32899.rc158164967@nixpkgs.nixlore.dev>
In-Reply-To: <32899.rc158164224@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.rc158164224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158164967
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -20,56 +21,112 @@
> [...]
> -
> -  for (size_t i = 0; i < len; i++) {
> -    if ((env = getenv(names[i]))) {
> -      if (asprintf(ptr++, "%s=%s", names[i], env) < 0)
> -        errorf(EX_OSERR, "asprintf");
> +#define LEN(x) sizeof(x) / sizeof(*x)
> +
> +char *env_blacklist[] = {};

It's unused for now.

This variable is supposed to be filled in presumably when @abbradar gets better.
