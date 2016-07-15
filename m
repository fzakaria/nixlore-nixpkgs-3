From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace unrar with unarchiver
Date: Fri, 15 Jul 2016 10:09:42 +0000
Message-ID: <16868.c232913071@nixpkgs.nixlore.dev>
In-Reply-To: <16868@nixpkgs.nixlore.dev>
References: <16868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16868#issuecomment-232913071
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer has been working towards proper support for objective-c Foundation libraries and gnustep-make making my PR redundant and my WIP package likely obsolete.

~~I've taken the first step into packaging this in https://github.com/NixOS/nixpkgs/pull/16981.~~

~~Note however that what follows is quite hard for me to do without OSX to test things out:~~
~~1, The build wants to use gcc for objective-c but that's isDarwin... I can force it with `( gcc.cc.override { langObjC = true; } )` in buildInputs or I can just use clang and edit the Makefile.~~
~~2. The real tricky part is that I need the Foundation libraries but they're currently under an os-specific path.~~

~~As it is, I won't touch this further without testing changes on both Darwin and Linux. Here's what I have so far if anyone wants to keep working on this:~~

```
{ stdenv, fetchurl, gnustep-make, unzip, clang, Foundation, libobjc }:

stdenv.mkDerivation rec {
  name = "${pname}-${version}";
  pname = "unar";
  version = "1.10.1";

  src = fetchurl {
    url = "http://unarchiver.c3.cx/downloads/${pname}${version}_src.zip";
    sha256 = "0aq9zlar5vzr5qxphws8dm7ax60bsfsw77f4ciwa5dq5lla715j0";
  };

  buildInputs = [
    gnustep-make unzip clang Foundation libobjc
    # ( gcc.cc.override { langObjC = true; } ) #takes forever to compile. use clang instead.
  ];

  postPatch = ''
    substituteInPlace Makefile.linux \
      --replace "CC = gcc" "CC=clang" \
      --replace "CXX = g++" "CXX=clang++" \
      --replace "OBJCC = gcc" "OBJCC=clang" #\
      #--replace "OBJCXX = g++" "OBJCXX=clang++"
  '';

  makefile = "Makefile.linux";

  sourceRoot = "./The Unarchiver/XADMaster";

  meta = with stdenv.lib; {
    homepage = http://unarchiver.c3.cx/unarchiver;
    description = "an archive unpacker program";
    longDescription = ''
      The Unarchiver is an archive unpacker program with support for the popular \
      zip, RAR, 7z, tar, gzip, bzip2, LZMA, XZ, CAB, MSI, NSIS, EXE, ISO, BIN, \
      and split file formats, as well as the old Stuffit, Stuffit X, DiskDouble, \
      Compact Pro, Packit, cpio, compress (.Z), ARJ, ARC, PAK, ACE, ZOO, LZH, \
      ADF, DMS, LZX, PowerPacker, LBR, Squeeze, Crunch, and other old formats. 
    '';
    license = licenses.lgpl21Plus;
  };
}

```

~~Make sure to cherry-pick the gnustep-make PR I submitted since gnustep-make is broken in linux without it.~~

Good luck :)
