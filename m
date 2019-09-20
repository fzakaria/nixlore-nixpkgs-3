From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ply: add rsync to native build inputs
Date: Fri, 20 Sep 2019 17:17:02 +0000
Message-ID: <69005.rc326725354@nixpkgs.nixlore.dev>
In-Reply-To: <69005.rc326672853@nixpkgs.nixlore.dev>
References: <69005@nixpkgs.nixlore.dev> <69005.rc326672853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69005#discussion_r326725354
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ply/default.nix b/pkgs/os-specific/linux/ply/default.nix
> @@ -7,7 +7,7 @@ let
>  in stdenv.mkDerivation {
>    pname = "ply";
>    inherit version;
> -  nativeBuildInputs = [ autoreconfHook flex yacc p7zip ];
> +  nativeBuildInputs = [ autoreconfHook flex yacc p7zip rsync ];

It seems to be a problem in `linuxPackages_latest.ply` according to hydra: https://hydra.nixos.org/eval/1543648?filter=.ply&compare=1543612&full=#tabs-still-fail
