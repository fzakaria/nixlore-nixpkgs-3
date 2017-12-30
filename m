From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Sat, 30 Dec 2017 02:31:32 +0000
Message-ID: <33132.rc159115330@nixpkgs.nixlore.dev>
In-Reply-To: <33132.patch.5db4ef45637c@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.patch.5db4ef45637c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r159115330
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/rtmidi/default.nix b/pkgs/development/libraries/audio/rtmidi/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, fetchFromGitHub, autoconf, automake, libtool, libjack2, alsaLib, pkgconfig }:
>  
>  stdenv.mkDerivation rec {
> -  version = "2.1.1";
> +  version = "3.0.0";

From [RtMidi page](http://www.music.mcgill.ca/~gary/rtmidi/):

> The version number has been bumped to 3.0.0 because of the past API change concerning the renaming of the RtError class to RtMidiError.

That might be problematic, I'll check if this bump breaks other packages and if it does, I'll add a separate derivation for v3...
