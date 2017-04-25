From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix makewrapper unsupported args
Date: Tue, 25 Apr 2017 10:16:51 +0000
Message-ID: <25185.rc113157409@nixpkgs.nixlore.dev>
In-Reply-To: <25185.patch.ece5387b0970@nixpkgs.nixlore.dev>
References: <25185@nixpkgs.nixlore.dev> <25185.patch.ece5387b0970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25185#discussion_r113157409
X-GitHub-Login: zimbatm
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

wouldn't it make sense to use a switch case here instead?
