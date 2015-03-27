From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Fri, 27 Mar 2015 02:48:05 +0000
Message-ID: <7013.c86795355@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-86795355
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Keep in mind FFmpeg is not a simple program, but an entire multimedia manipulation framework that is actually fairly complex.  My goal is to have as close as possible to a feature complete ffmpeg package.  Most distros package a very small subset of ffmpeg's dependencies and only Gentoo comes close to having a fully featured build (which is close to the same size if you consider the extra comments I have added to the build which make the Nix version longer).  In the case of Nix there is also the problem of reproducible builds since everyone isn't building ffmpeg locally as with gentoo.  The biggest problem with making it reproducible is that ffmpeg's configure script is a broken nightmare.  It tries to assume to many things at runtime so to counter this I made it so that flags are set explicitly.  If something is not enabled it is explicitly disabled to ensure that build failures are caught.  A number of the optionals are also there to prevent users from disabling codependent features and still allow flexibility.  An example is that you can set configure flags in such a way that even with the ffmpeg executable explicitly enabled it will fail to build the executable, but the build will succeed.  There are also cases where ffmpeg has an internal implementation of a decoder/encoder/filter/etc... and enabling an external library overrides the internal implementation (e.g. using openssl instead of gnutls also requires you to use rtmpdump instead of the internal rtmp implementation which has a slightly different feature set).

Yeah that part about null switching was poorly worded, I'm not sure what I meant.

There are some changes I need to add to all-packages.nix for darwin to disable alsa, pulseaudio, etc..., basically they just need to be set to null.  I need to go through all of the dependencies again to double check what all needs to be disabled on darwin before doing so.
