From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup misc cleanups
Date: Thu, 13 Jul 2017 19:28:36 +0000
Message-ID: <27336.rc127309671@nixpkgs.nixlore.dev>
In-Reply-To: <27336.rc127296875@nixpkgs.nixlore.dev>
References: <27336@nixpkgs.nixlore.dev> <27336.rc127296875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27336#discussion_r127309671
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -422,50 +421,55 @@ fi
>  
>  
>  substitute() {
> -    local input="$1"
> -    local output="$2"
> +    local input=$1
> +    local output=$2

I don't find this an improvement, it's just forces people to learn another special case in bash syntax instead of using the obviously safe variant.
