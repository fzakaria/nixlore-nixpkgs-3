From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use -iframework instead of -F
Date: Wed, 03 Jul 2019 06:43:06 +0000
Message-ID: <63904.rc299797594@nixpkgs.nixlore.dev>
In-Reply-To: <63904.rc298776622@nixpkgs.nixlore.dev>
References: <63904@nixpkgs.nixlore.dev> <63904.rc298776622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63904#discussion_r299797594
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
> @@ -70,12 +70,12 @@ ccWrapper_addCVars () {
>      local role_post role_pre
>      getHostRoleEnvHook
>  
> -    if [[ -d "$1/include" ]]; then
> -        export NIX_${role_pre}CFLAGS_COMPILE+=" ${ccIncludeFlag:--isystem} $1/include"

PR message says

> Also remove ccIncludeFlag lookup, this was unused & not very useful.
