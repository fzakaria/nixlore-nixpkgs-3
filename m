From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: switch to libav_12
Date: Mon, 16 Apr 2018 20:27:38 +0000
Message-ID: <38811.rc181874420@nixpkgs.nixlore.dev>
In-Reply-To: <38811.rc181242694@nixpkgs.nixlore.dev>
References: <38811@nixpkgs.nixlore.dev> <38811.rc181242694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38811#discussion_r181874420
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

I followed the history of HandBrake through many years. And also FFMpeg -> LibAV fork and their competition and feuds. So I understand their stands and words, who main developers of HandBrake are, and why they use LibAV.

People can use HandBrake with FFMpeg if they would have need, or gains from that. But HB upstream would say to them - "is not supported".

Many people do compile and use it it with FFMpeg.
And developers somehow support FFMpeg (defacto).

They stance is much because of feuds they had in the past, and because the situation is painful for LibAV. And their experience with distribution package maintainers.

Like, current NixOS version works only on FFMpeg, and I do not see people changing that through the years.

Since we do it as nondefault option - it is only an additional option.

If we serious about that, HandBrake distributes with it's own versions of LibAV and all other libraries. We have policy - not to do that, and we successfully use upstream NixOS packages - but that is not supported by HB upstream.
