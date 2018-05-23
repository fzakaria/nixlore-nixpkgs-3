From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Wed, 23 May 2018 18:03:44 +0000
Message-ID: <40990.rc190345880@nixpkgs.nixlore.dev>
In-Reply-To: <40990.rc190249879@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev> <40990.rc190249879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#discussion_r190345880
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -25,21 +27,52 @@ stdenv.mkDerivation rec {
> [...]
> +      execve("${bash}/bin/bash", argv, environ);
> +      return 0;
> +    }
>    '';
> 
> -  postPatch = ''
> +  postPatch = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -F${CoreFoundation}/Library/Frameworks -F${CoreServices}/Library/Frameworks -F${Foundation}/Library/Frameworks"

Odd, CoreFoundation should be the only special case here (since it's already in the stdenv). I would expect something like this to work.

```nix
{
  preConfigure = ''
    export NIX_LDFLAGS="-F${CoreFoundation}/Library/Frameworks $NIX_LDFLAGS"
  '';
}
```

Nitpick: the configure phase is more appropriate for changing environment variables, etc.
