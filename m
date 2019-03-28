From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Static proot, wafHook cross compilation
Date: Thu, 28 Mar 2019 21:43:03 +0000
Message-ID: <58504.rc270210748@nixpkgs.nixlore.dev>
In-Reply-To: <58504.rc270208887@nixpkgs.nixlore.dev>
References: <58504@nixpkgs.nixlore.dev> <58504.rc270208887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58504#discussion_r270210748
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/waf/setup-hook.sh b/pkgs/development/tools/build-managers/waf/setup-hook.sh
> @@ -1,20 +1,40 @@
> [...]
>      if [[ -z "${dontAddPrefix:-}" && -n "$prefix" ]]; then
>          configureFlags="${prefixKey:---prefix=}$prefix $configureFlags"
>      fi
>  
> -    local flagsArray=(
> -        $configureFlags ${configureFlagsArray[@]}
> +    local flagsArray=(@crossFlags@);
> +    for flag in $configureFlags "${configureFlagsArray[@]}";

Makes sense, but this should probably go in another PR.
