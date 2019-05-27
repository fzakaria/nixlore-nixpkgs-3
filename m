From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: Allow multiple args
Date: Mon, 27 May 2019 16:04:45 +0000
Message-ID: <60559.rc287837965@nixpkgs.nixlore.dev>
In-Reply-To: <60559.rc287581802@nixpkgs.nixlore.dev>
References: <60559@nixpkgs.nixlore.dev> <60559.rc287581802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60559#discussion_r287837965
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -40,7 +41,10 @@ patchShebangs() {
>      local oldInterpreterLine
>      local newInterpreterLine
>  
> -    [ -e "$dir" ] || return 0
> +    if [ $# -eq 0 ]; then
> +        echo "No arguments supplied to patchShebangs" >&2
> +        exit 0

Why `>0`? That just pipes the string to a file with name "0"?
