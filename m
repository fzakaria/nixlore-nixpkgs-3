From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: 10.3.0 -> 10.3.1
Date: Wed, 24 Apr 2019 19:55:49 +0000
Message-ID: <60162.c486401646@nixpkgs.nixlore.dev>
In-Reply-To: <60162@nixpkgs.nixlore.dev>
References: <60162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60162#issuecomment-486401646
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, there are a couple of improvements we could use in this package:

- Jellyfin complains that it can't load the [Skia](https://github.com/mono/SkiaSharp) image processing library. The .dll and .so are packaged within Jellyfin's `$out` directory, so a quick and dirty fix would be (for linux x64):

```nix
  installPhase = ''
    install -dm 755 "$out/opt/jellyfin"
    cp -r * "$out/opt/jellyfin"

    makeWrapper "${dotnet-sdk}/bin/dotnet" $out/bin/jellyfin \
      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [
        sqlite fontconfig freetype stdenv.cc.cc.lib
      ]}:$out/opt/jellyfin/runtimes/linux-x64/native/" \
      --add-flags "$out/opt/jellyfin/jellyfin.dll --ffmpeg ${ffmpeg}/bin/ffmpeg"
  '';
```

Added dependencies into the LD_LIBRARY_PATH specifically for skia's .so

A way better solution would be to package SkiaSharp for NixOS, but I'm not sure there even is support in NixOS for building C# libraries :-/

- Another thing is that Jellyfin complains about the ffmpeg version, but it wants FFmpeg 4.0 only. Currently NixOS ships with FFmpeg 4.1 and FFmpeg 3.4, which makes Jellyfin complain either way. A discussion is happening [here](https://github.com/jellyfin/jellyfin/issues/555) for 4.1 support, but I think the consensus is heading towards them bundling their own version of FFmpeg? Which would make things harder for us :cry: (especially if they remove the `--ffmpeg` option).

Anyways, sorry to dump it all here, @dtzWill if you have time, could you add the Skia part into your PR? If you don't, or just want to push the version, no worries I'll try to find some time ^^
