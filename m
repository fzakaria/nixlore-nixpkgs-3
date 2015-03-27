From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Fri, 27 Mar 2015 06:37:02 +0000
Message-ID: <7013.c86842273@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-86842273
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, for right now I am probably going to disable everything on darwin that isn't working and fix the dependencies as I get to them.

It looks like the following we should be able to get working on darwin at some point in the future:
- frei0r-plugins
- gsm
- jack audio
- libssh
- libvpx (pic needs to be enabled for darwin as well)
- openal
- opencv
- pulseaudio (not sure if pulseaudio is need on osx)
- rtmpdump (there might be a problem with the package beacuse ffmpeg fails to build on linux with rtmpdump, it is only enabled(/required) if using openssl)
- wavpack
- xavs

The non-darwin packages are:
- alsa
- libraw1394
- libva
- v4l-utils
