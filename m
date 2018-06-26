From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phonon-backend-vlc: use qt5 by default
Date: Tue, 26 Jun 2018 12:36:20 +0000
Message-ID: <42586.rc198125537@nixpkgs.nixlore.dev>
In-Reply-To: <42586.rc198109883@nixpkgs.nixlore.dev>
References: <42586@nixpkgs.nixlore.dev> <42586.rc198109883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42586#discussion_r198125537
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tomahawk/default.nix b/pkgs/applications/audio/tomahawk/default.nix
> @@ -51,5 +51,6 @@ stdenv.mkDerivation rec {
>      homepage = http://tomahawk-player.org/;
>      license = licenses.gpl3Plus;
>      platforms = platforms.all;
> +    broken = true; # 2018-06-25

`tomahawk` was the only other package which depends on `phonon-backend-vlc`.
However it doesn't build anymore for some time (https://hydra.nixos.org/build/71873808) and I don't think it's worth to try making it compatible with my change as it's now unmaintained for quite a while according to c76ad476b0245c474c057b451ba6fec18e7f81f1)
