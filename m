From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: enable cross-compilation
Date: Fri, 23 Nov 2018 09:57:35 +0000
Message-ID: <50935.rc235889963@nixpkgs.nixlore.dev>
In-Reply-To: <50935.patch.90b063dd37f6@nixpkgs.nixlore.dev>
References: <50935@nixpkgs.nixlore.dev> <50935.patch.90b063dd37f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50935#discussion_r235889963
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

Do you know what binaries it tries to compile for the builder?
