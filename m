From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ants: set $ANTSPATH variable in shell scripts
Date: Wed, 22 Mar 2017 20:01:56 +0000
Message-ID: <24085.rc107516793@nixpkgs.nixlore.dev>
In-Reply-To: <24085.rc107262938@nixpkgs.nixlore.dev>
References: <24085@nixpkgs.nixlore.dev> <24085.rc107262938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24085#discussion_r107516793
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/ants/default.nix b/pkgs/applications/science/biology/ants/default.nix
> @@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
>    checkPhase = "ctest";
>    doCheck = false;
>  
> +  postFixup = ''
> +    sed -e "6a \$ENV{'ANTSPATH'}=\"$out/bin/\";" -i $out/bin/antsNeuroimagingBattery
> +    grep -l ANTSPATH $out/bin/*sh | xargs sed -e "2a export ANTSPATH=$out/bin/" -i --

Fixed, thanks.
