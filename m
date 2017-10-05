From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsb-release: wrap to ensure needed utilities are available
Date: Thu, 05 Oct 2017 08:14:57 +0000
Message-ID: <30103.rc142874425@nixpkgs.nixlore.dev>
In-Reply-To: <30103.patch.78785a06f99d@nixpkgs.nixlore.dev>
References: <30103@nixpkgs.nixlore.dev> <30103.patch.78785a06f99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30103#discussion_r142874425
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lsb-release/default.nix b/pkgs/os-specific/linux/lsb-release/default.nix
> @@ -16,7 +16,14 @@ stdenv.mkDerivation rec {
>  
>    installFlags = [ "prefix=$(out)" ];
>  
> -  buildInputs = [ perl getopt ];
> +  nativeBuildInputs  = [ makeWrapper coreutils getopt ];
> +
> +  buildInputs = [ perl ];

perl is native (runs when building), coreutils and getopt are target (run where this package is supposed to run).
