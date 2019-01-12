From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic: 1.2.10 -> 1.2.28
Date: Sat, 12 Jan 2019 22:49:56 +0000
Message-ID: <53844.rc247328494@nixpkgs.nixlore.dev>
In-Reply-To: <53844.patch.8434b51224c3@nixpkgs.nixlore.dev>
References: <53844@nixpkgs.nixlore.dev> <53844.patch.8434b51224c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53844#discussion_r247328494
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/saleae-logic/default.nix b/pkgs/development/tools/misc/saleae-logic/default.nix
> @@ -91,7 +92,7 @@ stdenv.mkDerivation rec {
>      description = "Software for Saleae logic analyzers";
>      homepage = http://www.saleae.com/;
>      license = licenses.unfree;
> -    platforms = [ "x86_64-linux" "i686-linux" ];
> +    platforms = subtractLists platforms.i686 platforms.linux;

I hadn't seen this before, so I evaluated it in nix repl. Turns out that platforms.i686 is of a different type than platforms.linux, so nothing gets subtracted:
```
$ nix repl '<nixpkgs>'
nix-repl> (lib.subtractLists lib.platforms.i686 lib.platforms.linux) == lib.platforms.linux
true
```
Actually, I'm confused about platforms.linux no longer being a simple list of strings (["x86_64-linux" ...]). (I'm not that active in nixpkgs development.)

I guess I'd just do ```platforms = [ "x86_64-linux" ]``` for now, unless someone can tell us what the proper way to limit to 64-bit linux with platforms.* attribute.
