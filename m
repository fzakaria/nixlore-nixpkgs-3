From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Wed, 20 Dec 2017 22:15:59 +0000
Message-ID: <32899.rc158150721@nixpkgs.nixlore.dev>
In-Reply-To: <32899.patch.08156be32705@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.patch.08156be32705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158150721
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -20,56 +21,112 @@
> [...]
> -char **env_build(char *names[], size_t len) {
> -  char *env, **ret = malloc((len + 1) * sizeof(char *)), **ptr = ret;
> -
> -  for (size_t i = 0; i < len; i++) {
> -    if ((env = getenv(names[i]))) {
> -      if (asprintf(ptr++, "%s=%s", names[i], env) < 0)
> -        errorf(EX_OSERR, "asprintf");
> +#define LEN(x) sizeof(x) / sizeof(*x)

nitpick:

```diff
- #define LEN(x) sizeof(x) / sizeof(*x)
+ #define LEN(x) (sizeof(x) / sizeof(*x))
```
