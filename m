From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix ffmpeg build
Date: Sat, 26 Dec 2026 13:23:48 +0000
Message-ID: <607442.rc5060724008@nixpkgs.nixlore.dev>
In-Reply-To: <607442.patch.f8e8ab276225@nixpkgs.nixlore.dev>
References: <607442@nixpkgs.nixlore.dev> <607442.patch.f8e8ab276225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607442#discussion_r5060724008
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226132348.daxuQGUO8GaToMYb9Kf4BlHaq1tGX1xpBoxnkxGZp8U@z>

> diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
> @@ -152,7 +152,7 @@ let
>        "${src}/contrib/ffmpeg/A22-fix-d3d11-static-pool-size-error.patch"
>        "${src}/contrib/ffmpeg/A23-movenc-set-the-chapters-track-language-to-the-same-a.patch"
>        "${src}/contrib/ffmpeg/A24-movenc-use-version-2-audio-descriptor-for-2-channels.patch"
> -      "${src}/contrib/ffmpeg/A26-avformat-movenc-fix-mov_create_dvd_sub_decoder_speci.patch"
> +      # "${src}/contrib/ffmpeg/A26-avformat-movenc-fix-mov_create_dvd_sub_decoder_speci.patch" # included in ffmpeg 8.1.4

Just remove the line. No need to accumulate old cruft. Comment in the commit message is sufficient.
