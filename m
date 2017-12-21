From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Thu, 21 Dec 2017 00:03:40 +0000
Message-ID: <32899.rc158168014@nixpkgs.nixlore.dev>
In-Reply-To: <32899.rc158163775@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.rc158163775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158168014
X-GitHub-Login: dezgeg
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

But every C programmer who reads `asprintf(&ret, "%s%s", x, y)` immediately knows it's just concatenating two strings.

And in fact you're using this in precisely one place, with a constant string as the other arg. Just
````
char *host_target = strjoin("host/", prefix_dirent->d_name)
````
->
````
char *host_target;
asprintf(&host_target, "host/%s", prefix_dirent->d_name);
````
to make it even more simpler.
