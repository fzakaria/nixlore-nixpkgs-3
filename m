From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:33:17 +0000
Message-ID: <26805.rc124071186@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124071186
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -287,66 +299,68 @@ findInputs() {
> [...]
> -    done
> -fi
> +transitiveInputs() {
> +    local pkg="$1"
> +    local offset="$2"
> 
> +    local i
> +    for i in {-2..1}; do

This `-2` I saw above, but it's a magic constant, which I don't want to see.
