From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Fri, 03 Nov 2017 15:04:52 +0000
Message-ID: <31182.rc148807742@nixpkgs.nixlore.dev>
In-Reply-To: <31182.patch.438fb59e6f98@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev> <31182.patch.438fb59e6f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#discussion_r148807742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -0,0 +1,181 @@
> [...]
> +    errorf(EX_OSERR, "fork");
> +
> +  if (cpid == 0) {
> +    uid_t uid = getuid();
> +    gid_t gid = getgid();
> +
> +    if (uid == -1)
> +      errorf(EX_OSERR, "getuid");

Errno might be shadowed here by getgid call. The return value must be check immediately.
