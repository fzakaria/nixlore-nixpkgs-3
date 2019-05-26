From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: Allow multiple args
Date: Sun, 26 May 2019 14:06:49 +0000
Message-ID: <60559.rc287599475@nixpkgs.nixlore.dev>
In-Reply-To: <60559.rc287581818@nixpkgs.nixlore.dev>
References: <60559@nixpkgs.nixlore.dev> <60559.rc287581818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60559#discussion_r287599475
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -29,9 +32,7 @@ patchShebangs() {
>          shift
>      fi
>  
> -    local dir="$1"
> -
> -    header "patching script interpreter paths in $dir"
> +    echo "patching script interpreter paths in $@"

But it just calls echo and is marked as obsolete. https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L115
