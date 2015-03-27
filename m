From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Fri, 27 Mar 2015 05:08:15 +0000
Message-ID: <7013.c86826821@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-86826821
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codyopel: 

@spwhitt and I got `ffmpeg` building over in `##nix-darwin` this evening.

Here's a list of dependencies that need to be nulled to get it building:

```
alsaLib
frei0r
gsm
jack2
libmodplug
libraw1394
libssh
libva
libvpx
openal
opencv
pulseaudio
rtmpdump
samba
v4l_utils
wavpack
xavs
```

For testing, we put this list this in `all-packages.nix` like so:

```
ffmpeg_2_5 = callPackage ../development/libraries/ffmpeg/2.5.nix {
  alsaLib = if stdenv.isDarwin then null else alsaLib;
  (...and so on...)
};
```

Obviously doing this here has the big drawback of needing to do this for every version, but we've only tested this against 2.5.  Do you have any ideas about how to improve upon this?

We also need to add this to `configureFlags` in `ffmpeg`'s `generic.nix`:

```
(if stdenv.isDarwin then "--cc=clang" else null)
```

@spwhitt is putting together PRs to get `fftw` and `soxr` building on Darwin, and, together with these changes, we should have this situation sorted.
