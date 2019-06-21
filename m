From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable cross compilation on buildGoPackage
Date: Fri, 21 Jun 2019 10:08:16 +0000
Message-ID: <63603.rc296177131@nixpkgs.nixlore.dev>
In-Reply-To: <63603.patch.6a27d63a882d@nixpkgs.nixlore.dev>
References: <63603@nixpkgs.nixlore.dev> <63603.patch.6a27d63a882d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63603#discussion_r296177131
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
> @@ -81,7 +81,14 @@ let
> [...]
>  
> -    inherit (go) GOOS GOARCH;
> +    inherit (go) GOOS GOARCH GO386 CGO_ENABLED;
> +
> +    GOHOSTARCH = go.GOHOSTARCH or null;
> +    GOHOSTOS = go.GOHOSTOS or null;
> +    CC_FOR_TARGET = go.CC_FOR_TARGET or null;
> +    CXX_FOR_TARGET = go.CXX_FOR_TARGET or null;

Does the build use `CC_FOR_TARGET` or `CXX_FOR_TARGET` in this case at all or is it just a helper for `$CC` below?
