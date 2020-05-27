From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Wed, 27 May 2020 02:12:48 +0000
Message-ID: <88821.c634384228@nixpkgs.nixlore.dev>
In-Reply-To: <88821@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#issuecomment-634384228
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones Thanks for packaging this! I tried this out and it works perfectly.

Regarding licensing, sm64pc depends on n64-fast32-engine, which has a [license](https://github.com/Emill/n64-fast3d-engine/blob/master/LICENSE.txt) stating that the source can be redistributed, but not the binary. This would definitely have to be marked as unfree.

To avoid the infinite recursion, you could rename the argument to something other than `baseRom`, but you could also just directly set the default:
```nix
{ stdenv, fetchFromGitHub, requireFile, python3, pkg-config
, audiofile, SDL2, hexdump, makeFlags ? []
, baseRom ?
  requireFile {
    name = "baserom.us.z64";
    message = ''
      This nix expression requires that baserom.us.z64 is
      already part of the store. To get this file you can dump your US Super Mario 64 cartridge's contents
      and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
    '';
    sha256 = "17ce077343c6133f8c9f2d6d6d9a4ab62c8cd2aa57c40aea1f490b4c8bb21d91";
  }
}:

stdenv.mkDerivation rec {
  ...
  inherit makeFlags baseRom;
  ...
}
```
