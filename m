From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsidplayfp: 1.8.7 -> 2.0.4, sidplayfp: 1.4.4 -> 2.0.2, fix API options
Date: Tue, 04 Aug 2020 06:09:45 +0000
Message-ID: <82674.rc464820766@nixpkgs.nixlore.dev>
In-Reply-To: <82674.rc464730918@nixpkgs.nixlore.dev>
References: <82674@nixpkgs.nixlore.dev> <82674.rc464730918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82674#discussion_r464820766
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sidplayfp/default.nix b/pkgs/applications/audio/sidplayfp/default.nix
> @@ -1,20 +1,32 @@
> -{ stdenv, fetchurl, pkgconfig, libsidplayfp }:
> +{ stdenv, lib, fetchurl
> +, pkgconfig
> +, libsidplayfp
> +, alsaSupport ? stdenv.isLinux, alsaLib
> +, pulseSupport ? stdenv.isLinux, libpulseaudio
> +}:

Why exactly is this common? I don't quite get the point of it, maybe I'm missing something. If it's e.g. to protect against alsaLib being unavailable for some platform wouldn't `alsaSupport = false;` be enough for that?

Edit: I'm trying to understand when and why I should incorporate this more into other derivations of mine as well.
