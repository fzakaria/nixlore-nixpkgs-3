From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 12:00:56 +0000
Message-ID: <50835.rc234974739@nixpkgs.nixlore.dev>
In-Reply-To: <50835.patch.79b94624686b@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev> <50835.patch.79b94624686b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#discussion_r234974739
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -184,8 +187,8 @@ go.stdenv.mkDerivation (
>      runHook preInstall
>  
>      mkdir -p $bin
> -    dir="$NIX_BUILD_TOP/go/bin"
> -    [ -e "$dir" ] && cp -r $dir $bin
> +    dir="$NIX_BUILD_TOP/go/bin/${gobin_prefix}"

I wonder if we should remove the prefix already in the `buildPhase` in case someone breaks it by overriding `installPhase`?
