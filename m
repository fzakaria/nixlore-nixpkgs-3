From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: SteamCMD
Date: Fri, 10 Mar 2017 22:59:58 +0000
Message-ID: <23719.c285808563@nixpkgs.nixlore.dev>
In-Reply-To: <23719@nixpkgs.nixlore.dev>
References: <23719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23719#issuecomment-285808563
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried it locally, but that doesn't work because of unknown reason (exit code after update, no segfault):

```
{ stdenv, lib, fetchurl }:
    
stdenv.mkDerivation {
  name = "steamcmd";

  src = fetchurl {
    url = "http://media.steampowered.com/installer/steamcmd_linux.tar.gz";
    sha256 = "1f7rl3mhb6rqxw4w5x6nnv04myv8gyknmz91pdp06i2s3pw85qy7";
  };
    
  buildCommand = ''
    unpackPhase
    install -Dm755 steamcmd.sh $out/bin/steamcmd
    patchShebangs $out/bin/steamcmd
    sed -i "s,^STEAMROOT=.*,STEAMROOT=$out/libexec,g" $out/bin/steamcmd
    install -Dm755 linux32/steamcmd $out/libexec/linux32/steamcmd
    patchelf \
      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
      --set-rpath "${lib.makeLibraryPath [ stdenv.cc.cc ]}" \
      $out/libexec/linux32/steamcmd
  '';
}
```

(call with `callPackage_i686`).

EDIT: I did the package independently, so this is not an implicit message "this way of packaging is better".
