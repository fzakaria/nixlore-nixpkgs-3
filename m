From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup misc cleanups
Date: Wed, 12 Jul 2017 19:38:13 +0000
Message-ID: <27336.rc127051277@nixpkgs.nixlore.dev>
In-Reply-To: <27336.patch.30a14204149c@nixpkgs.nixlore.dev>
References: <27336@nixpkgs.nixlore.dev> <27336.patch.30a14204149c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27336#discussion_r127051277
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -422,50 +421,52 @@ fi
>  
>  
>  substitute() {
> -    local input="$1"
> -    local output="$2"
> +    local input=$1; shift
> +    local output=$1; shift

`shift` also takes a numeric argument, so you can do e.g., `local foo=$1 bar=$2; shift 2` to achieve the same effect.
