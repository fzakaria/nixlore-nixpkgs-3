From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: SteamCMD
Date: Fri, 10 Mar 2017 20:26:07 +0000
Message-ID: <23719.c285775616@nixpkgs.nixlore.dev>
In-Reply-To: <23719@nixpkgs.nixlore.dev>
References: <23719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23719#issuecomment-285775616
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly I deleted the code, but it wasn't far from

    with import <nixpkgs> {};

    stdenv.mkDerivation {
      name = "steamcmd-20170309";

      src = fetchurl {
          url = https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz;
          sha256 = "c7e382f81d5a44036ebb21fd6aa77f68fb4ac0b6d6f4c209ef389b05eba0f9b8";
      };

      installPhase = ''
        mkdir -p $out/{lib,bin}
        cp steamcmd $out/bin
        cp lib*.so.* $out/bin
        patchelf \
            --set-interpreter ${stdenv.glibc}/lib/ld-linux-x86-64.so.2 \
            --set-rpath $out/lib \
            $out/bin/steamcmd
      '';
    }

I am indeed running 64bit, while trying to hack it together using already-existing closures(?) in the nix/store, it did complain about 32/64 ELF values.

EDIT: I recovered the file and the notes:
While testing, I found a ld-linux.so.2 that would let me run it (32bit?) before crashing due to invalid library ELF type, but while making the nix function, I couldn't find ld-linux.so.2, only the -x86-64 version.
