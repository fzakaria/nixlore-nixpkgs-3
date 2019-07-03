From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: use C compiler from Nix
Date: Wed, 03 Jul 2019 20:05:15 +0000
Message-ID: <64252.rc300133639@nixpkgs.nixlore.dev>
In-Reply-To: <64252.patch.f22f9491275b@nixpkgs.nixlore.dev>
References: <64252@nixpkgs.nixlore.dev> <64252.patch.f22f9491275b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64252#discussion_r300133639
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/plan9port/builder.sh b/pkgs/tools/system/plan9port/builder.sh
> @@ -3,10 +3,26 @@ source $stdenv/setup
> [...]
>  
> +plan9portLinkFlags()
> +{
> +    local -a linkFlags=()
> +    eval set -- "$NIX_LDFLAGS"
> +    while (( $# > 0 )); do
> +        if [[ $1 = -rpath ]]; then
> +            linkFlags+=( "-Wl,-rpath" "-Wl,$2" )

```suggestion
            linkFlags+=( "-Wl,-rpath,$2" )
```
