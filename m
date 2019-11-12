From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] denemo: add WrapGAppsHook
Date: Tue, 12 Nov 2019 14:48:46 +0000
Message-ID: <72903.rc345247846@nixpkgs.nixlore.dev>
In-Reply-To: <72903.patch.5f373708ddec@nixpkgs.nixlore.dev>
References: <72903@nixpkgs.nixlore.dev> <72903.patch.5f373708ddec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72903#discussion_r345247846
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/denemo/default.nix b/pkgs/applications/audio/denemo/default.nix
> @@ -2,7 +2,7 @@
>  , libjack2, gettext, intltool, guile_2_0, lilypond
>  , glib, libxml2, librsvg, libsndfile, aubio
>  , gtk3, gtksourceview, evince, fluidsynth, rubberband
> -, portaudio, portmidi, fftw, makeWrapper }:
> +, portaudio, portmidi, fftw, makeWrapper, wrapGAppsHook }:

No need to use `wrapProgram`, you can remove one wrapping layer using `gappsWrapperArgs` as described in https://nixos.org/nixpkgs/manual/#ssec-gnome-hooks.
