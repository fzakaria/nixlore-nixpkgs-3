From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeWrapper: postpone /share linking till final buildEnv
Date: Mon, 09 Jan 2017 23:54:16 +0000
Message-ID: <21771.rc95274417@nixpkgs.nixlore.dev>
In-Reply-To: <21771.rc95267184@nixpkgs.nixlore.dev>
References: <21771@nixpkgs.nixlore.dev> <21771.rc95267184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21771#discussion_r95274417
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

That's right, but my test adds _wrapped_ derivation as its path, so it creates the scenario that you describe and yet, somehow, collision doesn't occur. _Why_ it isn't is beyond me. To show it in more verbosity, this Nix expression:
```
with import <nixpkgs> {};

let
  pkg = kde5.kdeWrapper {
    unwrapped = [ kde5.gwenview.unwrapped ];
    targets = [ "bin/gwenview" ];
    paths = [ kde5.kipi-plugins ];
  };

in buildEnv {
  name = "foo";
  paths = [ pkg ];
  ignoreCollisions = false;
  checkCollisionContents = true;
}
```
should be equivalent to my older experiment (so, it won't show collision warnings). I can't reproduce it right now to be sure though because my ISP blocks `cache.nixos.org` again -_-. Can you try?
