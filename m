From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Thu, 30 Apr 2020 01:39:16 +0000
Message-ID: <85922.rc417707791@nixpkgs.nixlore.dev>
In-Reply-To: <85922.patch.bdcbfc77c9bd@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev> <85922.patch.bdcbfc77c9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#discussion_r417707791
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -75,6 +75,9 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/Nheko-Reborn/nheko";
>      maintainers = with maintainers; [ ekleog fpletz ];
>      platforms = platforms.all;
> +    # Should compile for MacOS 10.14 or higher but I don't know a way to mark
> +    # it as broken only under this condition, fixes for this are welcome
> +    broken = stdenv.isDarwin;

Could squash with the previous darwin commit.
