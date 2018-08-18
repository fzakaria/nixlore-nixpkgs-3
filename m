From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: Darwin support, fix dependencies and installed outputs
Date: Sat, 18 Aug 2018 18:28:09 +0000
Message-ID: <45300.rc211082829@nixpkgs.nixlore.dev>
In-Reply-To: <45300.patch.07eebd36293d@nixpkgs.nixlore.dev>
References: <45300@nixpkgs.nixlore.dev> <45300.patch.07eebd36293d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45300#discussion_r211082829
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/quaternion/default.nix b/pkgs/applications/networking/instant-messengers/quaternion/default.nix
> @@ -11,20 +11,30 @@ stdenv.mkDerivation rec {
> [...]
>      ln -s ${libqmatrixclient.src} lib
>    '';
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString (!stdenv.isDarwin) ''
>      substituteInPlace $out/share/applications/quaternion.desktop \
>        --replace 'Exec=quaternion' "Exec=$out/bin/quaternion"
> +  '' + lib.optionalString stdenv.isDarwin ''

You can just use
```nix
if stdenv.isDarwin then ''
  ...
'' else ''
  ...
''
```
