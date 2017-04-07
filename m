From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg + SDL
Date: Fri, 07 Apr 2017 09:43:00 +0000
Message-ID: <24658.c292491291@nixpkgs.nixlore.dev>
In-Reply-To: <24658@nixpkgs.nixlore.dev>
References: <24658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24658#issuecomment-292491291
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is kinda ugly but is all that needs to be changed for SDL.
```nix
{ sdlSupport ? !stdenv.isArm, SDL, SDL2 }:
{
  buildInputs = optional sdlSupport (if minVer "3.2" then SDL2 else SDL);
  configureFlags = [
    (ifMinVer "2.5" (if ! minVer "3.2" && sdlSupport then "--enable-sdl" else null))
    (ifMinVer "3.2" (if sdlSupport then "--enable-sdl2" else null))
  ];
}
```
I partially scrapped this build and rewrote it a while back, if you look back in the commit history before we dropped support for older versions it should give you some ideas for a cleaner generic build.  This build also merges ffmpeg and ffmpeg-full into a single derivation.
https://github.com/triton/triton/tree/master/pkgs/all-pkgs/f/ffmpeg as well as the overrides in all-packages.nix
