From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various cross-compilation fixes
Date: Thu, 29 Nov 2018 02:33:02 +0000
Message-ID: <51154.rc237335334@nixpkgs.nixlore.dev>
In-Reply-To: <51154.rc236914094@nixpkgs.nixlore.dev>
References: <51154@nixpkgs.nixlore.dev> <51154.rc236914094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51154#discussion_r237335334
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -62,6 +62,9 @@ in stdenv.mkDerivation rec {
>    doCheck = true;
>  
>    postInstall = glib.flattenInclude + ''
> +    substituteInPlace $dev/bin/freetype-config \
> +      --replace ${buildPackages.pkgconfig} ${pkgconfig}

Yeah I would straight up
```shell
rm "$dev/bin"
cp -r "${buildPackages.freetype.dev}/bin" "$dev/"
```
and file an issue upstream with the maintainer so we can easily build `*-config` as a separate derivation and sidestep the issue entirely.

`*-config` style stuff sucks for the same reason compilers insisting on building their own standard libraries sucks. Packages' installations should be for only one platform (/ not cross bootstrapping stages).
