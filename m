From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeWrapper: postpone /share linking till final buildEnv
Date: Mon, 09 Jan 2017 23:17:16 +0000
Message-ID: <21771.rc95269271@nixpkgs.nixlore.dev>
In-Reply-To: <21771.rc95267184@nixpkgs.nixlore.dev>
References: <21771@nixpkgs.nixlore.dev> <21771.rc95267184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21771#discussion_r95269271
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix b/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix
> @@ -61,13 +61,9 @@ stdenv.mkDerivation {
> [...]
> -
> +    mkdir -p "$out/nix-support"
>      for drv in $unwrapped; do
> -        if [ -a "$drv/nix-support/propagated-user-env-packages" ]; then
> -            mkdir -p "$out/nix-support"
> -            cat "$drv/nix-support/propagated-user-env-packages" >> "$out/nix-support/propagated-user-env-packages"
> -        fi
> +        echo "$drv" >> "$out/nix-support/propagated-user-env-packages"

I thought so too and initially wanted to set higher priority for the wrapper to remedy this. However, experiment showed that somehow that's not the case:

```
$ nix-build -E 'with import ./. {}; buildEnv { name = "foo"; paths = [ kde5.gwenview ]; ignoreCollisions = false; checkCollisionContents = true; }'
```

completed without any collision warnings. I'm still wary of this however (that's part of why I'm unsure if this is a good idea). It solves problem of linking unwrapped `/share` on the other hand.
