From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Thu, 21 Dec 2017 00:32:00 +0000
Message-ID: <32899.rc158171312@nixpkgs.nixlore.dev>
In-Reply-To: <32899.patch.08156be32705@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.patch.08156be32705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158171312
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -96,16 +153,24 @@ int nftw_rm(const char *path, const struct stat *sb, int type,
> [...]
> +  if (getenv("NIX_CHROOTENV") != NULL)
> +    errorf(EX_USAGE, "can't create chrootenv inside chrootenv");
> +
> +  if (setenv("NIX_CHROOTENV", "1", false) < 0)
> +    errorf(EX_IOERR, "setenv");
> +
>    char tmpl[] = "/tmp/chrootenvXXXXXX";
>    char *root = mkdtemp(tmpl);

`root` is not removed in the error case.
