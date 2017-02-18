From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epic5: changed rm, cp, chmod to use pkgs.coreutils
Date: Sat, 18 Feb 2017 19:17:53 +0000
Message-ID: <22951.rc101900354@nixpkgs.nixlore.dev>
In-Reply-To: <22951.rc101900265@nixpkgs.nixlore.dev>
References: <22951@nixpkgs.nixlore.dev> <22951.rc101900265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22951#discussion_r101900354
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/epic5/default.nix b/pkgs/applications/networking/irc/epic5/default.nix
> @@ -17,14 +17,14 @@ stdenv.mkDerivation rec {
>  
>    postConfigure = ''
>      substituteInPlace bsdinstall \
> -      --replace /bin/cp cp \
> -      --replace /bin/rm rm \
> -      --replace /bin/chmod chmod
> +      --replace /bin/cp ${pkgs.coreutils}/bin/cp \

Done :)
