From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Improve `set -u` compliance
Date: Mon, 14 Aug 2017 19:48:02 +0000
Message-ID: <28269.rc133043939@nixpkgs.nixlore.dev>
In-Reply-To: <28269.patch.3c9cf282bba0@nixpkgs.nixlore.dev>
References: <28269@nixpkgs.nixlore.dev> <28269.patch.3c9cf282bba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28269#discussion_r133043939
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -34,7 +34,7 @@ cppInclude=1
>  expandResponseParams "$@"
>  declare -i n=0
>  nParams=${#params[@]}
> -while [ "$n" -lt "$nParams" ]; do
> +while (( "$n" < "$nParams" )); do

Ah, I guess this readability fix crept in too.
