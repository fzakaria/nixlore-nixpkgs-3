From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper: 1.3.3 -> 1.4.3
Date: Tue, 05 Sep 2017 12:45:43 +0000
Message-ID: <29018.rc136977330@nixpkgs.nixlore.dev>
In-Reply-To: <29018.patch.1db53fb938da@nixpkgs.nixlore.dev>
References: <29018@nixpkgs.nixlore.dev> <29018.patch.1db53fb938da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29018#discussion_r136977330
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyper/default.nix b/pkgs/applications/misc/hyper/default.nix
> @@ -1,21 +1,22 @@
> [...]
>  stdenv.mkDerivation rec {
> -  version = "1.3.3";
> +  version = "1.4.3";
>    name = "hyper-${version}";
>    src = fetchurl {
> -    url = "https://github.com/zeit/hyper/releases/download/${version}/hyper_${version}.deb";
> -    sha256 = "1i68n77yv1g4dfx4xfmcb06mfpwhf0gnb3wmldg2gxkhs0fn19zg";
> +    url = "https://github.com/zeit/hyper/releases/download/${version}/hyper_${version}_amd64.deb";

This is not running on 32bit on then, right?
This is ok, but `platforms` should be also updated:

```diff
- platforms = [ "i686-linux" "x86_64-linux" ];
+ platforms = [ "x86_64-linux" ];
```
