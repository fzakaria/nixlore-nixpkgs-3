From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add spotifyd package and service
Date: Sat, 20 Jul 2019 11:41:05 +0000
Message-ID: <65092.rc305577151@nixpkgs.nixlore.dev>
In-Reply-To: <65092.patch.e6dd87c438ed@nixpkgs.nixlore.dev>
References: <65092@nixpkgs.nixlore.dev> <65092.patch.e6dd87c438ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65092#discussion_r305577151
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, pkgconfig, openssl
> +, withALSA ? true, alsaLib ? null
> +, withPulseAudio ? false, libpulseaudio ? null
> +, withPortAudio ? false, portaudio ? null
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "spotifyd-${version}";

Please replace with `pname = "spotifyd";` and `name` will be taken care of for you.
