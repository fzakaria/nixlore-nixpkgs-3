From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust build support: Find Cargo.lock file upwards in tree
Date: Sat, 14 Oct 2017 17:10:48 +0000
Message-ID: <30412.rc144698775@nixpkgs.nixlore.dev>
In-Reply-To: <30412.patch.06279b45db4c@nixpkgs.nixlore.dev>
References: <30412@nixpkgs.nixlore.dev> <30412.patch.06279b45db4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30412#discussion_r144698775
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-deps b/pkgs/build-support/rust/fetch-cargo-deps
> @@ -50,7 +50,18 @@ EOF
> [...]
>  
> -    if [[ ! -f Cargo.lock ]]; then
> +    find_upwards() {
> +        [[ "$(realpath "$1")" == "/" ]] && return 1
> +        if [ -f "$1/$2" ]; then
> +            echo "$1/$2"
> +        else
> +            func "../$1" "$2"

this should be `find_upwards`
