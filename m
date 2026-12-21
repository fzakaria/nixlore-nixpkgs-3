From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: fix riscv64-linux build
Date: Mon, 21 Dec 2026 06:33:34 +0000
Message-ID: <562573.rc4997745624@nixpkgs.nixlore.dev>
In-Reply-To: <562573.patch.8200dff44f0b@nixpkgs.nixlore.dev>
References: <562573@nixpkgs.nixlore.dev> <562573.patch.8200dff44f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562573#discussion_r4997745624
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -31,15 +31,17 @@
> [...]
>    swig,
>    python3,
>    alsaSupport ? stdenv.hostPlatform.isLinux,
>    alsa-lib,
>    pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
>    libpulseaudio,
> -  browserSupport ? true,
> +  browserSupport ? lib.meta.availableOn stdenv.hostPlatform cef-binary,

This has already been implemented in OBS, so if you rebase on top of current master, and drop this one line, everything should be up to date
