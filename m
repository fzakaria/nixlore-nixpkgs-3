From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Avoid subshells
Date: Fri, 20 Sep 2019 15:33:44 +0000
Message-ID: <69131.rc326685841@nixpkgs.nixlore.dev>
In-Reply-To: <69131.rc326682863@nixpkgs.nixlore.dev>
References: <69131@nixpkgs.nixlore.dev> <69131.rc326682863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69131#discussion_r326685841
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
> @@ -61,9 +62,8 @@ do
>      if
>          PATH=$_PATH type -p "@targetPrefix@${cmd}" > /dev/null
>      then
> -        upper_case="$(echo "$cmd" | tr "[:lower:]" "[:upper:]")"
> -        export "${role_pre}${upper_case}=@targetPrefix@${cmd}";
> -        export "${upper_case}${role_post}=@targetPrefix@${cmd}";
> +        export "${role_pre}${cmd^^}=@targetPrefix@${cmd}";
> +        export "${cmd^^}${role_post}=@targetPrefix@${cmd}";

Oh! running `nix-shell` shows that it is not impure anymore yay!!!
