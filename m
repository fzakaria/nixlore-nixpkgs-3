From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ply: add rsync to native build inputs
Date: Fri, 20 Sep 2019 15:05:07 +0000
Message-ID: <69005.rc326672853@nixpkgs.nixlore.dev>
In-Reply-To: <69005.patch.48c0062fe928@nixpkgs.nixlore.dev>
References: <69005@nixpkgs.nixlore.dev> <69005.patch.48c0062fe928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69005#discussion_r326672853
X-GitHub-Login: bjornfor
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

Why should rsync be added? Please say why in the commit message. (This package builds fine on master and release-19.09, so it cannot be a build fix.)
