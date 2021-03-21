From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qjoypad: 4.1.0 -> 4.3.0
Date: Sun, 21 Mar 2021 03:56:49 +0000
Message-ID: <74330.rc598216412@nixpkgs.nixlore.dev>
In-Reply-To: <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev> <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330#discussion_r598216412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
> @@ -1,20 +1,20 @@
> [...]
> -    cd src
> -    substituteInPlace config --replace /bin/bash ${stdenv.shell}
> -    mkdir -p $out
> -    export NIX_LDFLAGS="$NIX_LDFLAGS -rpath ${libX11}/lib"
> -  '';
> -  meta = {
> +
> +  nativeBuildInputs = [ pkgconfig cmake ];

```suggestion
  nativeBuildInputs = [ pkg-config cmake ];
```
