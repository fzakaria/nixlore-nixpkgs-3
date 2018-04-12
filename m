From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: switch to libav_12
Date: Thu, 12 Apr 2018 22:38:53 +0000
Message-ID: <38811.rc181242694@nixpkgs.nixlore.dev>
In-Reply-To: <38811.patch.f0b4978da303@nixpkgs.nixlore.dev>
References: <38811@nixpkgs.nixlore.dev> <38811.patch.f0b4978da303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38811#discussion_r181242694
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -43,12 +45,13 @@ stdenv.mkDerivation rec {
> [...]
> +    lame ffmpeg libdvdread libdvdnav libbluray mp4v2 mpeg2dec x264 x265 libvpx]
> +    ++ lib.optionals useGtk [
>      glib gtk3 libappindicator-gtk3 libnotify
>      gst_all_1.gstreamer gst_all_1.gst-plugins-base dbus-glib udev
> -    libgudev
> -  ]) ++ (lib.optionals useFdk [fdk_aac]);
> +    libgudev]
> +    ++ (if useFfmpeg then [ffmpeg] else [libav_12])

I made it this way. Is it right way?
