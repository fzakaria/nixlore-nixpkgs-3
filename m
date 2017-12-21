From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Thu, 21 Dec 2017 00:26:01 +0000
Message-ID: <32899.rc158170630@nixpkgs.nixlore.dev>
In-Reply-To: <32899.rc158163775@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.rc158163775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158170630
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -20,56 +21,112 @@
> [...]
> +  if (mkdir(to, 0755) < 0)
> +    errorf(EX_IOERR, "mkdir");
> +
> +  if (mount(from, to, "bind", MS_BIND | MS_REC, NULL) < 0)
> +    errorf(EX_OSERR, "mount");
> +}
> +
> +char *strjoin(char *dir, char *name) {

OK, point taken. `errorf` uses the same DSL anyway so it seems there is not much use in implementing simpler `asprintf`, at least not without dropping `errorf`.
