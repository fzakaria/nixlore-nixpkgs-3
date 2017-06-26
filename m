From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:22:16 +0000
Message-ID: <26805.rc124068670@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124068670
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
> @@ -4,11 +4,11 @@ if [ -n "@coreutils_bin@" ]; then
>    PATH="@coreutils_bin@/bin"
>  fi
>  
> -if [ -n "$NIX_GNAT_WRAPPER_START_HOOK" ]; then
> -    source "$NIX_GNAT_WRAPPER_START_HOOK"
> +if [ -n "$NIX_@infixSalt@_GNAT_WRAPPER_START_HOOK" ]; then
> +    source "$NIX_@infixSalt@_GNAT_WRAPPER_START_HOOK"

There are many occurrences of "source", but "." is much more portable. 
Example usage: `. ./myfile.sh`
