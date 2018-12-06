From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: Use alternative interpreters in multilib envs
Date: Thu, 06 Dec 2018 02:27:38 +0000
Message-ID: <51588.rc239309687@nixpkgs.nixlore.dev>
In-Reply-To: <51588.patch.d020c6290bfb@nixpkgs.nixlore.dev>
References: <51588@nixpkgs.nixlore.dev> <51588.patch.d020c6290bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51588#discussion_r239309687
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -97,9 +102,14 @@ findDependency() {
>  }
>  
>  autoPatchelfFile() {
> -    local dep rpath="" toPatch="$1"
> +    local dep interpreter rpath="" toPatch="$1"
> +
> +    if [ "$(getElfClass "$toPatch")" = "ELF32" ]; then

Note that this should be determined only *after* we already know that the file is an executable, which is something I already ordered wrong in the first place btw.
