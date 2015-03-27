From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Fri, 27 Mar 2015 05:19:28 +0000
Message-ID: <7013.c86828557@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-86828557
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spwhitt
I was discussing with someone else possibly adding a minimal version that consists only of the libraries for programs to build against in addition to the current ffmpeg package, but it wouldn't include any external dependencies beyond those required to build the libraries.  This would also resolve the circular dependency issues you mentioned if only the ffmpeg libraries are needed to build opencv.

And no the null switching doesn't quite work like that, @copumpkin described it properly

Relating to `libtheora` vs. `libtheora ? null`,  `? null` allows you to override it to null so that it won't build with that dependency.

@copumpkin
Overall I don't expect most people to change the defaults, beyond enabling features disabled by default.  However are you referring to exposing the optional external dependencies with the null switching or to the configure options like Build/Program/Library options, I suppose both.  As far as the null switching of the optional external dependencies it is used to explicitly enable or disable the configure flag thus the reason for having it (also if darwin overrides are added in all-packages is doesn't require retooling), not just for configurability (and for the issue of external libraries overriding internal features being a use case for disabling them).  For the other sections of the build like Build/Program/Library options, not all of them are necessary, but the library options for example, there is a dependency tree of certain libraries being dependent on one another and also some libraries have external library dependencies, which are used in the asserts (example relating to libraries [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/ffmpeg/generic.nix#L236L244)).  Most of this build is to get ffmpeg to build consistently and reproducibly rather than for modifying it, all while still allowing one to do so.

@henrytill 
Thanks for checking what isn't building on darwin, some of those need to be fixed to support darwin.
The libvpx 1.3.0 release unfortunately does not support OSX 10.10, and it isn't building on 10.9.
Alsa, pulseaudio, v4l-utils and a couple others actually need to be disabled on darwin and I will open a PR tonight to start making all the necessary changes that will add the changes for all versions of ffmpeg.
