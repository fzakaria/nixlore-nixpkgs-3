From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Avoid subshells
Date: Fri, 20 Sep 2019 15:30:06 +0000
Message-ID: <69131.rc326684228@nixpkgs.nixlore.dev>
In-Reply-To: <69131.rc326682863@nixpkgs.nixlore.dev>
References: <69131@nixpkgs.nixlore.dev> <69131.rc326682863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69131#discussion_r326684228
X-GitHub-Login: matthewbauer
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

I don't think we need to worry about builtin bash anyway. It can be an issue with bootstrapping, but we just need to tell people to build a newer Bash before they build Nix from source.
