From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxen: remove unused gstreamer dependencies
Date: Thu, 15 Nov 2018 00:08:10 +0000
Message-ID: <50373.rc233669759@nixpkgs.nixlore.dev>
In-Reply-To: <50373.patch.3e7b6b5bfa6b@nixpkgs.nixlore.dev>
References: <50373@nixpkgs.nixlore.dev> <50373.patch.3e7b6b5bfa6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50373#discussion_r233669759
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -19,7 +19,7 @@
>  
>  , alsaSupport ? stdenv.isLinux, alsaLib
>  , pulseaudioSupport ? stdenv.isLinux, libpulseaudio
> -, ffmpegSupport ? true, gstreamer, gst-plugins-base
> +, ffmpegSupport ? true

Shouldn't this flag be removed entirely? I am wondering because how is `ffmpeg` pulled in if enabled?

The tor-browser-bundle has an explicit reference to ffmpeg.
