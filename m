From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Wed, 20 Dec 2017 23:35:47 +0000
Message-ID: <32899.rc158163954@nixpkgs.nixlore.dev>
In-Reply-To: <32899.rc158162164@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.rc158162164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158163954
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -20,56 +21,112 @@
> [...]
> +char **env_filter(char *envp[]) {
> +  char **filtered_envp = malloc(sizeof(*envp));
> +  size_t n = 0;
> +
> +  while (*envp != NULL) {
> +    bool blacklisted = false;
> +
> +    for (size_t i = 0; i < LEN(env_blacklist); i++) {

I don't think so:
```
$ cat example.c
#include <stdio.h>

#define LEN(x) sizeof(x) / sizeof(*x)

char *zzz[] = {"a", "b", "c"};

int main() {
  printf("%lu\n", LEN(zzz));
  return 0;
}
$ nix-shell -p gcc gnumake --run 'make example'
$ ./example
3
```
