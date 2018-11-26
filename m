From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: enable cross-compilation
Date: Mon, 26 Nov 2018 06:51:30 +0000
Message-ID: <50935.rc236137925@nixpkgs.nixlore.dev>
In-Reply-To: <50935.rc235889963@nixpkgs.nixlore.dev>
References: <50935@nixpkgs.nixlore.dev> <50935.rc235889963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50935#discussion_r236137925
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
> @@ -24,15 +25,16 @@ stdenv.mkDerivation rec {
>      patchShebangs tests
>    '';
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  depsBuildBuild = [ buildPackages.stdenv.cc buildPackages.pkgconfig ];

Back then it looked like it where using the compiler for the build architecture, but buildPackages.stdenv.cc indeed will produce binaries for the host architecture.
