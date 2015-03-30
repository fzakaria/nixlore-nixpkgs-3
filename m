From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake does not build libraries with fully-specified install name (Darwin)
Date: Mon, 30 Mar 2015 17:16:53 +0000
Message-ID: <6821.c87756454@nixpkgs.nixlore.dev>
In-Reply-To: <6821@nixpkgs.nixlore.dev>
References: <6821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6821#issuecomment-87756454
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I encountered this problem when debugging #7047.

See here: https://gist.github.com/henrytill/728c40c48e750da28f73

The offending libs in on lines 42, 48, 54, and 56 all use `cmake`: 
- `x265` 
  - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/x265/generic.nix
- `vid-stab`
  - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/vid-stab/default.nix
- `open_jpeg`
  - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/openjpeg/generic.nix
- `game-music-emu`
  - https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/game-music-emu/default.nix

We disabled them for now in the aforementioned `ffmpeg` PR (along with several other fixes to get it working on Darwin), but it would be nice to address this problem so that we could re-enable them, and deal with other `cmake`-related breakage on Darwin.
