From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Wed, 20 Dec 2017 23:30:39 +0000
Message-ID: <32899.rc158163167@nixpkgs.nixlore.dev>
In-Reply-To: <32899.patch.08156be32705@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.patch.08156be32705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158163167
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -161,7 +230,7 @@ int main(int argc, char *argv[]) {
> 
>      argv++;
> 
> -    if (execvpe(*argv, argv, env_build(env_whitelist, LEN(env_whitelist))) < 0)
> +    if (execvpe(*argv, argv, env_filter(environ)) < 0)

I think the code for the blacklist approach would be much simpler if you just used `execvp()` and just modified the current environment with `unsetenv()`.
