From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: switch to libav_12
Date: Thu, 12 Apr 2018 22:37:56 +0000
Message-ID: <38811.rc181242380@nixpkgs.nixlore.dev>
In-Reply-To: <38811.patch.f0b4978da303@nixpkgs.nixlore.dev>
References: <38811@nixpkgs.nixlore.dev> <38811.patch.f0b4978da303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38811#discussion_r181242380
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -14,12 +14,14 @@
> [...]
> +  lame, libdvdread, libdvdnav, libbluray,
>    mp4v2, mpeg2dec, x264, x265, libmkv,
>    fontconfig, freetype, hicolor-icon-theme,
>    glib, gtk3, intltool, libnotify,
>    gst_all_1, dbus-glib, udev, libgudev, libvpx,
> -  useGtk ? true, wrapGAppsHook ? null, libappindicator-gtk3 ? null, useFdk ? false, fdk_aac ? null
> +  useGtk ? true, wrapGAppsHook ? null, libappindicator-gtk3 ? null,
> +  useFfmpeg ? false, libav_12 ? null, ffmpeg ? null,

Here is the switch.
