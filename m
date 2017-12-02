From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Sat, 02 Dec 2017 17:46:47 +0000
Message-ID: <29396.rc154502023@nixpkgs.nixlore.dev>
In-Reply-To: <29396.patch.bdd6c037c0b6@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.patch.bdd6c037c0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r154502023
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/utils.sh b/pkgs/build-support/cc-wrapper/utils.sh
> @@ -1,20 +1,35 @@
> [...]
>  
> +mangleVarBool() {
> +    local var="$1"
> +    shift
> +    local -a role_infixes=("$@")
> +
> +    local outputVar="${var/+/_@infixSalt@_}"
> +    declare -gxi ${outputVar}+=''

Nitpick: to me it's really strange to do `+=''` to an _integer_ variable (or pseudo-bool).  It seems to work OK in bash, but...
