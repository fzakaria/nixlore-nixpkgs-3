From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] [WIP] Build nixpkgs with gcc 8 by default
Date: Thu, 10 Jan 2019 18:04:14 +0000
Message-ID: <53760.rc246863566@nixpkgs.nixlore.dev>
In-Reply-To: <53760.patch.5a95030f7de1@nixpkgs.nixlore.dev>
References: <53760@nixpkgs.nixlore.dev> <53760.patch.5a95030f7de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53760#discussion_r246863566
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libomxil-bellagio/default.nix b/pkgs/development/libraries/libomxil-bellagio/default.nix
> @@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
>  
>    patches = [ ./fedora-fixes.patch ];
>  
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=array-bounds" ];

here to.
