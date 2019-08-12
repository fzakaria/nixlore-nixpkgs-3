From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic: 1.6.1 -> unstable-2019-08-13
Date: Mon, 12 Aug 2019 03:15:35 +0000
Message-ID: <66469.rc312772019@nixpkgs.nixlore.dev>
In-Reply-To: <66469.patch.d792c84f3516@nixpkgs.nixlore.dev>
References: <66469@nixpkgs.nixlore.dev> <66469.patch.d792c84f3516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66469#discussion_r312772019
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackmagic/default.nix b/pkgs/development/tools/misc/blackmagic/default.nix
> @@ -1,36 +1,38 @@
> [...]
>  with lib;
>  
>  stdenv.mkDerivation rec {
>    name = "blackmagic-${version}";
> -  version = "1.6.1";
> +  # use `git describe --always | tail -c +2` to match upstream version
> +  # format in flashed firmware
> +  version = "1.6.1-311-gfbf1963";

Is it important to match the version format in flashed firmware?
Otherwise, the convention to use for unstable software versions (commits from master for example) is
```
version = "unstable-YYYY-MM-DD";
```

in nixpkgs. The date being that of the commit.
