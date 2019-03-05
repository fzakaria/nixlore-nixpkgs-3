From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] chromium: Add optional vaapi hw video decoding support
Date: Tue, 05 Mar 2019 00:28:19 +0000
Message-ID: <56794.rc262302074@nixpkgs.nixlore.dev>
In-Reply-To: <56794.patch.6440c3079624@nixpkgs.nixlore.dev>
References: <56794@nixpkgs.nixlore.dev> <56794.patch.6440c3079624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56794#discussion_r262302074
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -127,6 +128,7 @@ let
>        ++ optionals gnomeSupport [ gnome.GConf libgcrypt ]
>        ++ optionals cupsSupport [ libgcrypt cups ]
>        ++ optional pulseSupport libpulseaudio
> +      ++ optional (VAAPISupport && (versionRange "72" "73")) libva

Does versionRange clamp to 72-73? Don't we probably want it for all versions > 72 ?
