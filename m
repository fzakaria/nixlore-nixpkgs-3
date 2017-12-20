From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Wed, 20 Dec 2017 23:29:48 +0000
Message-ID: <32899.rc158163044@nixpkgs.nixlore.dev>
In-Reply-To: <32899.rc158158993@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.rc158158993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158163044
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

`errorf` macro handles that (errno, or `strerror` have that information).
