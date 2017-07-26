From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix makewrapper unsupported args
Date: Wed, 26 Jul 2017 13:50:00 +0000
Message-ID: <25185.rc129576600@nixpkgs.nixlore.dev>
In-Reply-To: <25185.rc113157409@nixpkgs.nixlore.dev>
References: <25185@nixpkgs.nixlore.dev> <25185.rc113157409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25185#discussion_r129576600
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -32,26 +32,20 @@ makeWrapper() {
>      for ((n = 2; n < ${#params[*]}; n += 1)); do
>          p="${params[$n]}"
> 
> -        if test "$p" = "--set"; then
> +        if [[ "$p" == "--set" ]]; then

Ok Bash 3.2 is not *that* bad. Or-patterns can be used instead of fall-through (and in fact are a better solution).
```bash
# Works in bash 3.2
case n in
    p|n) echo yup;;
esac
```
