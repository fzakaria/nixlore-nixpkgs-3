From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsb-release: wrap to ensure needed utilities are available
Date: Fri, 06 Oct 2017 13:58:20 +0000
Message-ID: <30103.rc143196408@nixpkgs.nixlore.dev>
In-Reply-To: <30103.rc142874425@nixpkgs.nixlore.dev>
References: <30103@nixpkgs.nixlore.dev> <30103.rc142874425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30103#discussion_r143196408
X-GitHub-Login: dtzWill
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

Whoops! Fixed, thanks!
