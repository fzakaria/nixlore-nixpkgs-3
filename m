From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:32:27 +0000
Message-ID: <26805.rc124070992@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124070992
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -264,11 +264,23 @@ runHook preHook
> [...]
> +# Mutually-recursively find all build inputs. See the dependency section of the
> +# stdenv chapter of the Nixpkgs manual for the specification this algorithm
> +# implements.
>  findInputs() {
>      local pkg="$1"
> -    local var=$2
> -    local propagatedBuildInputsFile=$3
> +    local offset="$2"

More useless quoting.
