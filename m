From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-client: Use qt5's mkDerivation
Date: Thu, 22 Aug 2019 20:42:59 +0000
Message-ID: <67270.rc316876612@nixpkgs.nixlore.dev>
In-Reply-To: <67270.patch.041c82eb4077@nixpkgs.nixlore.dev>
References: <67270@nixpkgs.nixlore.dev> <67270.patch.041c82eb4077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67270#discussion_r316876612
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
> @@ -15,17 +15,14 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ]
>      ++ optional withShibboleth "-DBUILD_SHIBBOLETH_SUPPORT=ON";
>  
> -  postInstall = ''
> -    wrapProgram $out/bin/seafile-applet \
> -      --suffix PATH : ${stdenv.lib.makeBinPath [ ccnet seafile-shared ]}
> -  '';
> +  qtWrapperArgs = [ ''--suffix PATH : ${stdenv.lib.makeBinPath [ ccnet seafile-shared ]}''];

```suggestion
  qtWrapperArgs = [ 
  "--suffix PATH : ${stdenv.lib.makeBinPath [ ccnet seafile-shared ]}"
  ];
```
