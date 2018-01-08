From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mixxx: option for AAC support, fixes #29472
Date: Mon, 08 Jan 2018 07:18:11 +0000
Message-ID: <33587.rc160083702@nixpkgs.nixlore.dev>
In-Reply-To: <33587.r87136389@nixpkgs.nixlore.dev>
References: <33587@nixpkgs.nixlore.dev> <33587.r87136389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33587#discussion_r160083702
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
> @@ -2,8 +2,11 @@
>  , libopus, libshout, libsndfile, libusb1, libvorbis, pkgconfig
>  , portaudio, portmidi, protobuf, qt4, rubberband, scons, sqlite
>  , taglib, vampSDK
> +, aacSupport ? false, faad2 ? null, mp4v2 ? null

I would actually prefer this not to be optional unless there is a good reason to.
At the very least I think it should default to true.
