From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: 2.4.1 -> 2.4.2
Date: Mon, 30 Mar 2020 03:18:59 +0000
Message-ID: <83128.rc399906990@nixpkgs.nixlore.dev>
In-Reply-To: <83128.rc399735241@nixpkgs.nixlore.dev>
References: <83128@nixpkgs.nixlore.dev> <83128.rc399735241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83128#discussion_r399906990
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
> @@ -40,29 +60,41 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  preFixup = ''
> +    wrapQtApp $bin/bin/ffado-mixer
> +  '';
> +
>    meta = with stdenv.lib; {
>      homepage = http://www.ffado.org;

Thanks. Quoted.
