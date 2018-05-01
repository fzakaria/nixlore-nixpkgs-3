From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Refactor libprefixed packages to multioutput
Date: Tue, 01 May 2018 21:30:11 +0000
Message-ID: <38494.rc185339804@nixpkgs.nixlore.dev>
In-Reply-To: <38494.rc185238808@nixpkgs.nixlore.dev>
References: <38494@nixpkgs.nixlore.dev> <38494.rc185238808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38494#discussion_r185339804
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
> @@ -1,44 +1,57 @@
> [...]
> -
> -  optLibjack2 = shouldUsePkg libjack2;
> -  optDbus = shouldUsePkg dbus;
> -  optDbus_cplusplus = shouldUsePkg dbus_cplusplus;
> -  optAlsaLib = shouldUsePkg alsaLib;
> +# Mixer/tools dependencies
> +# FIXME: can we build mixer separately? Then we can farewell `libOnly` mode
> +# (otherwise we have perfect loop via qt -> pulseaudio -> jack -> ffado -> qt)

ffado' mixer is actually separate app, which have completely own dependencies (dbus-python and PyQt), so I feel  separate expression may be better solution. But would be nice to hear someone who use ffado.
