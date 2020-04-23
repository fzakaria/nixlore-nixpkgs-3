From: "FrauH0lle" <FrauH0lle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feral Gamemode
Date: Thu, 23 Apr 2020 07:13:50 +0000
Message-ID: <84682.c618224250@nixpkgs.nixlore.dev>
In-Reply-To: <84682@nixpkgs.nixlore.dev>
References: <84682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84682#issuecomment-618224250
X-GitHub-Login: FrauH0lle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will just give a bit of input as I tried to package `gamemode` just recently.

[inih](https://github.com/benhoyt/inih) was necessary as a new depenency
```nix
{ stdenv, lib, fetchFromGitHub
, meson
, ninja
, cmake
, pkg-config
}:

stdenv.mkDerivation rec {

  pname = "inih";
  version = "r48";

  src = fetchFromGitHub {
    owner = "benhoyt";
    repo = "inih";
    rev = "${version}";
    sha256 = "0517kxhvh6q39iyk1dj1dyp5anawdynlzv6zxx736x4mgf6i2f3k";
  };

  nativeBuildInputs = [ cmake meson ninja pkg-config ];

  configurePhase = "meson build --prefix=$out";
  buildPhase = "ninja -C build";
  installPhase = ''
    ninja -C build install
    '';

  meta = with lib; {
    description = "Simple .INI file parser in C, good for embedded systems.";
    platforms = platforms.linux;
  };
}
```
Then I followed the AUR packages and the nix wine packages:

`packages.nix`
```nix
{ stdenv_32bit, lib, pkgs, pkgsi686Linux, callPackage
}:

{
  gamemode32 = pkgsi686Linux.callPackage ./gamemode32.nix {
    pkgArches = [ pkgsi686Linux ];
    platforms = [ "i686-linux" "x86_64-linux" ];
  };
  gamemode = callPackage ./gamemode.nix {
    pkgArches = [ pkgs ];
    platforms = [ "x86_64-linux" ];
  };
}
```
`64bit`
```nix
{ stdenv, lib, fetchFromGitHub
, pkgArches
, platforms
, meson
, ninja
, cmake
, pkgconfig
, systemd
, polkit
, dbus
}:

let
  custompkgs = import <custompkgs> {};
in

stdenv.mkDerivation rec {

  pname = "gamemode";
  version = "1.5.1";

  src = fetchFromGitHub {
    owner = "FeralInteractive";
    repo = "gamemode";
    rev = "${version}";
    sha256 = "1gp480c8lqz2i576jibbg7gifibkli3rnhhp1k5yrqsbfbn4qxf7";
  };

  nativeBuildInputs = [ cmake meson ninja pkgconfig ];
  buildInputs = [ systemd dbus custompkgs.inih ];
  propagatedBuildInputs = [ polkit
                            systemd ];

  postPatch = ''
    substituteInPlace daemon/gamemode-tests.c --replace "/usr/bin/gamemoderun" $out/bin/gamemoderun
    '';

  configurePhase = "meson build --prefix=$out -Dwith-systemd-user-unit-dir=$out/lib/systemd/user --libexecdir $out/lib/gamemode";
  buildPhase = "ninja -C build";
  installPhase = ''
    ninja -C build install

    mkdir -p $out/share/doc/${pname}/example
    install -m644 -Dt $out/share/doc/${pname}/example example/gamemode.ini
    '';

  meta = with lib; {
    inherit platforms;
    description = "Optimise Linux system performance on demand.";
  };
}
```
`32bit`
```nix
{ stdenv, lib, fetchFromGitHub
, pkgArches
, platforms
, meson
, ninja
, cmake
, pkgconfig
, systemd
, polkit
, dbus
}:

let
  custompkgs = import <custompkgs> {};
in

stdenv.mkDerivation rec {

  pname = "gamemode32";
  version = "1.5.1";

  src = fetchFromGitHub {
    owner = "FeralInteractive";
    repo = "gamemode";
    rev = "${version}";
    sha256 = "1gp480c8lqz2i576jibbg7gifibkli3rnhhp1k5yrqsbfbn4qxf7";
  };

  nativeBuildInputs = [ cmake meson ninja pkgconfig ];
  buildInputs = [ systemd dbus custompkgs.inih ];
  propagatedBuildInputs = [ polkit
                            systemd ];

  configurePhase = "meson build --prefix=$out -Dwith-daemon=false -Dwith-examples=false -Dwith-systemd=false -Dwith-util=false --libdir lib32";
  buildPhase = "ninja -C build";
  installPhase = ''
    ninja -C build install
    '';

  meta = with lib; {
    inherit platforms;
    description = "Optimise Linux system performance on demand.";
  };
}
```
Then I added
```nix
systemd.packages = [ custompkgs.gamemode.gamemode ];
```
and, importantly, deactivated `powerManagement.cpuFreqGovernor`. Then I could run `gamemoded -t` and pass all tests. However, there are still some issues with the libraries.
```
gamemoderun lutris
...
ERROR: ld.so: object '/nix/store/mvcp6y1aq42c0lv51d2pczx3pmwfkcy5-gamemode-1.5.1/$LIB/libgamemodeauto.so.0' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
...
```
