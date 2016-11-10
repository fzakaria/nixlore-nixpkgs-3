From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Required NixOS packages to build wine from source
Date: Thu, 10 Nov 2016 23:00:47 +0000
Message-ID: <20283.c259833569@nixpkgs.nixlore.dev>
In-Reply-To: <20283@nixpkgs.nixlore.dev>
References: <20283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20283#issuecomment-259833569
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you add xorg.libX11 and libx86? Usually it is required to use a `nix-shell` to get the development version including headers of a package. Otherwise you only binaries and executables.

I came up with the following list by looking at `nixpkgs/pkgs/misc/emulators/wine/base.nix`

```
nix-shell -p pkgconfig fontforge makeWrapper flex bison freetype xorg.libX11 xorg.libXi xorg.libXcursor xorg.libXrandr xorg.libXrender xorg.libXxf86vm xorg.libXcomposite xorg.libXext
```

there other optional packages listed there near buildInputs depending what features should be supported by wine. There is also `wineStaging`, which should be a bit newer.
