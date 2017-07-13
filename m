From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup misc cleanups
Date: Thu, 13 Jul 2017 21:40:20 +0000
Message-ID: <27336.rc127339194@nixpkgs.nixlore.dev>
In-Reply-To: <27336.rc127296875@nixpkgs.nixlore.dev>
References: <27336@nixpkgs.nixlore.dev> <27336.rc127296875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27336#discussion_r127339194
X-GitHub-Login: copumpkin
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

Agree with @dezgeg here. Shell quoting is such a pain and source of subtle bugs already; although it may be technically correct, why not be explicit when we can do so trivially? This particular gun might have a fancy high tech anti-foot-shot protection device in it, but I'd rather just point it away from my feet.
