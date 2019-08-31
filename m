From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: 1.3.0 -> 1.4
Date: Sat, 31 Aug 2019 11:55:50 +0000
Message-ID: <67733.rc319721655@nixpkgs.nixlore.dev>
In-Reply-To: <67733.rc319710639@nixpkgs.nixlore.dev>
References: <67733@nixpkgs.nixlore.dev> <67733.rc319710639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67733#discussion_r319721655
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -218,6 +218,6 @@ stdenv.mkDerivation rec {
>      homepage = http://mplayerhq.hu;
>      license = "GPL";
>      maintainers = [ stdenv.lib.maintainers.eelco ];
> -    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
> +    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];

I went back as far as the hydra history goes (2.5y), https://hydra.nixos.org/job/nixpkgs/trunk/mplayer.aarch64-linux/all?page=14 and aarch64 didn't ever build.
