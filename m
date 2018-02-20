From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio-dlna
Date: Tue, 20 Feb 2018 22:18:59 +0000
Message-ID: <35245.rc169479071@nixpkgs.nixlore.dev>
In-Reply-To: <35245.rc169476798@nixpkgs.nixlore.dev>
References: <35245@nixpkgs.nixlore.dev> <35245.rc169476798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35245#discussion_r169479071
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
> @@ -0,0 +1,25 @@
> +{ fetchFromGitHub, stdenv, pythonPackages, lame, opusTools, faac, flac, sox, vorbisTools }:
> +
> +pythonPackages.buildPythonApplication rec {
> +  name = "pulseaudio-dlna";
> +  version = "2017-11-01";

As the project uses a couple python libraries this seems appropriate to not roadblock other projects, when updating python libraries.
