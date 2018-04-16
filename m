From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: switch to libav_12
Date: Mon, 16 Apr 2018 20:47:28 +0000
Message-ID: <38811.rc181879947@nixpkgs.nixlore.dev>
In-Reply-To: <38811.rc181242694@nixpkgs.nixlore.dev>
References: <38811@nixpkgs.nixlore.dev> <38811.rc181242694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38811#discussion_r181879947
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

The main thing is to make default way - the upstream supported. While allow people the freedom also.

That would allow us to talk to upstream and get more support from upstream.

Because HandBrake otherwise, if we not comply and people would post bugreports to them - they have a pattern of blacklisting distributions and packages.
They would just respond "use official upstream sources, - do not use X package." after some number of bugreports, if our default package would not comply.
