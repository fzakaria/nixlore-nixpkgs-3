From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Add Darwin as platform to various "broken" packages that actually build
Date: Sun, 23 Apr 2017 10:50:26 +0000
Message-ID: <25066.rc112830725@nixpkgs.nixlore.dev>
In-Reply-To: <25066.patch.d21afc0b2969@nixpkgs.nixlore.dev>
References: <25066@nixpkgs.nixlore.dev> <25066.patch.d21afc0b2969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25066#discussion_r112830725
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/default.nix b/pkgs/development/libraries/opencv/default.nix
> @@ -81,6 +83,6 @@ stdenv.mkDerivation rec {
>      homepage = http://opencv.org/;
>      license = stdenv.lib.licenses.bsd3;
>      maintainers = with stdenv.lib.maintainers; [viric flosse];
> -    platforms = with stdenv.lib.platforms; linux;
> +    platforms = with stdenv.lib.platforms; linux ++ darwin;

I'm not sure what's going on here, but it seems like the `darwin` variable here is shadowed by the function argument for some reason.

```
error: value is a set while a list was expected, at pkgs/development/libraries/opencv/default.nix:86:44
```
