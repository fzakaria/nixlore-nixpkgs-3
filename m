From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] chromium: Add optional vaapi hw video decoding support
Date: Tue, 05 Mar 2019 20:40:36 +0000
Message-ID: <56794.rc262680592@nixpkgs.nixlore.dev>
In-Reply-To: <56794.rc262302074@nixpkgs.nixlore.dev>
References: <56794@nixpkgs.nixlore.dev> <56794.rc262302074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56794#discussion_r262680592
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -127,6 +128,7 @@ let
>        ++ optionals gnomeSupport [ gnome.GConf libgcrypt ]
>        ++ optionals cupsSupport [ libgcrypt cups ]
>        ++ optional pulseSupport libpulseaudio
> +      ++ optional (VAAPISupport && (versionRange "72" "73")) libva

yeah I guess we could replace that by a 
```suggestion
      ++ optional (VAAPISupport && (versionAtLeast version "73")) libva
```
as future versions will, whatever is the patchset required, need libva build dep.
