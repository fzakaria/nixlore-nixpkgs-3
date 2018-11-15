From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxen: remove unused gstreamer dependencies
Date: Thu, 15 Nov 2018 17:07:16 +0000
Message-ID: <50373.rc233930589@nixpkgs.nixlore.dev>
In-Reply-To: <50373.rc233669759@nixpkgs.nixlore.dev>
References: <50373@nixpkgs.nixlore.dev> <50373.rc233669759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50373#discussion_r233930589
X-GitHub-Login: pbogdan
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

AFAICT it bundles the needed headers and the libraries are loaded at runtime via `dlopen` so the package isn't needed at build time. For runtime the libraries are added to the `LD_LIBRARY_PATH` in the wrapper (`wrapper.nix` next to this file) based on whether the browser that is being wrapped was built with ffmpeg support.
