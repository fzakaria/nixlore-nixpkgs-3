From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove mumble JACK patch
Date: Sat, 04 Jan 2020 02:16:17 +0000
Message-ID: <76920.c570748437@nixpkgs.nixlore.dev>
In-Reply-To: <76920@nixpkgs.nixlore.dev>
References: <76920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76920#issuecomment-570748437
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the patch fails.
```
$ nix-shell -p "(import <unstable> { config.mumble.jackSupport = true; }).mumble"
these derivations will be built:
  /nix/store/98szzgbhvsdmig5rnw5hkms6nmj8zqz2-mumble-1.3.0.drv
these paths will be fetched (6.06 MiB download, 44.65 MiB unpacked):
  /nix/store/1zd04qzyxha4rmjnsm3z0qw0jl2f6j5d-qttools-5.12.6-dev
  /nix/store/5d22b4h8h4ivqjg86bmlgnizpfsn3142-libsndfile-1.0.28-bin
  /nix/store/8s360bg6k35fb75zi2f2wi8lbdzjll33-libpulseaudio-13.0-dev
  /nix/store/jjnxgy8jm4yvl9h6m4hc289y2524sfwf-libsndfile-1.0.28-dev
  /nix/store/km5m77gww7nfyjid7kqbrkrn94qm56h8-rnnoise-0.0.1
  /nix/store/l4awgg974xkfpcrpf4g8fnjsap89wmp3-source
  /nix/store/qiak78rljs6ij9y4z1yk7098f2d5n6cf-hook
  /nix/store/w4w8l2jjyrlj2p1zwg89l4kwa3xpm3n8-qttools-5.12.6-bin
copying path '/nix/store/l4awgg974xkfpcrpf4g8fnjsap89wmp3-source' from 'https://cache.nixos.org'...
copying path '/nix/store/qiak78rljs6ij9y4z1yk7098f2d5n6cf-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/8s360bg6k35fb75zi2f2wi8lbdzjll33-libpulseaudio-13.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/km5m77gww7nfyjid7kqbrkrn94qm56h8-rnnoise-0.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5d22b4h8h4ivqjg86bmlgnizpfsn3142-libsndfile-1.0.28-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/w4w8l2jjyrlj2p1zwg89l4kwa3xpm3n8-qttools-5.12.6-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/jjnxgy8jm4yvl9h6m4hc289y2524sfwf-libsndfile-1.0.28-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1zd04qzyxha4rmjnsm3z0qw0jl2f6j5d-qttools-5.12.6-dev' from 'https://cache.nixos.org'...
building '/nix/store/98szzgbhvsdmig5rnw5hkms6nmj8zqz2-mumble-1.3.0.drv'...
qmakePrePhase
unpacking sources
unpacking source archive /nix/store/l4awgg974xkfpcrpf4g8fnjsap89wmp3-source
source root is source
patching sources
applying patch /nix/store/2livfijbshsm29bjh7z0d4ww7kcsdlfm-mumble-jack-support.patch
The next patch would create the file src/mumble/JackAudio.cpp,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored
The next patch would create the file src/mumble/JackAudio.h,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored
patching file src/mumble/mumble.pro
Hunk #1 FAILED at 93.
Hunk #2 succeeded at 492 with fuzz 1 (offset 382 lines).
1 out of 2 hunks FAILED -- saving rejects to file src/mumble/mumble.pro.rej
builder for '/nix/store/98szzgbhvsdmig5rnw5hkms6nmj8zqz2-mumble-1.3.0.drv' failed with exit code 1
error: build of '/nix/store/98szzgbhvsdmig5rnw5hkms6nmj8zqz2-mumble-1.3.0.drv' failed
```
