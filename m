From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] buildGoModule: building Go binaries in two phases
Date: Thu, 14 Mar 2019 17:02:39 +0000
Message-ID: <57080.rc265671951@nixpkgs.nixlore.dev>
In-Reply-To: <57080.patch.28435e47b149@nixpkgs.nixlore.dev>
References: <57080@nixpkgs.nixlore.dev> <57080.patch.28435e47b149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57080#discussion_r265671951
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -146,11 +135,9 @@ let
> [...]
>          if [ -n "$subPackages" ]; then
> -          echo "$subPackages" | sed "s,\(^\| \),\1$goPackagePath/,g"
> +          echo "./$subPackages"
>          else
> -          pushd "$NIX_BUILD_TOP/go/src" >/dev/null
> -          find "$goPackagePath" -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort | uniq
> -          popd >/dev/null
> +          find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort | uniq

```suggestion
          find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique
```
