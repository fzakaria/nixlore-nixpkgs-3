From: "iwinux" <iwinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httping: add libintl to buildInputs on Darwin
Date: Fri, 12 Oct 2018 00:25:14 +0000
Message-ID: <48188.rc224641747@nixpkgs.nixlore.dev>
In-Reply-To: <48188.rc224447286@nixpkgs.nixlore.dev>
References: <48188@nixpkgs.nixlore.dev> <48188.rc224447286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48188#discussion_r224641747
X-GitHub-Login: iwinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/httping/default.nix b/pkgs/tools/networking/httping/default.nix
> @@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
>      '';
>      license = licenses.agpl3;
>      maintainers = with maintainers; [ rickynils ];
> -    platforms = platforms.linux;
> +    platforms = [ "x86_64-linux" ] ++ platforms.darwin;

@fpletz That was a mistake. Now fixed :)
