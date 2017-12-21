From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Thu, 21 Dec 2017 00:40:50 +0000
Message-ID: <32899.rc158172347@nixpkgs.nixlore.dev>
In-Reply-To: <32899.rc158158993@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.rc158158993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158172347
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -20,56 +21,112 @@
> [...]
> +
> +  filtered_envp[n] = NULL;
> +  return filtered_envp;
> +}
> +
> +void bind(char *from, char *to) {
> +  if (mkdir(to, 0755) < 0)
> +    errorf(EX_IOERR, "mkdir");

While technically `mkdir` is a low-level syscall, everyone knows what `mkdir` does, or they would not be able to install NixOS in the first place :-)

Also, I don't think you'd be able to come up with a more helpful message for `unshare` than what we currently have. What about `asprintf`, `getenv`, `nftw`? In fact, if I were to remove `unshare` from error messages that currently have it, it would make debugging harder for me.

Also, using function name makes error much more googleable, which helps if it's user-recoverable.

`strerror` is supposed to generate user-friendly messages, and I think it's doing a pretty good job. `mkdir(/foo/bar): no such file or directory` is a user-friendly error message.
