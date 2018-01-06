From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercollider: added alsaLib as dependency, req. for MIDI on Linux
Date: Sat, 06 Jan 2018 04:48:19 +0000
Message-ID: <33262.rc160017625@nixpkgs.nixlore.dev>
In-Reply-To: <33262.patch.b1aeaaa9a549@nixpkgs.nixlore.dev>
References: <33262@nixpkgs.nixlore.dev> <33262.patch.b1aeaaa9a549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33262#discussion_r160017625
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
> @@ -1,6 +1,8 @@
>  { stdenv, fetchurl, cmake, pkgconfig
>  , libjack2, libsndfile, fftw, curl, gcc
>  , libXt, qtbase, qttools, qtwebkit, readline
> +, withAlsa ? !stdenv.isDarwin, alsaLib             # ALSA is required for MIDI to work in SC
> +, withAvahi ? false, avahi                         # Avahai is optional dependency

`qtbase` already depends on `avahi`, no need to make it optional here.
