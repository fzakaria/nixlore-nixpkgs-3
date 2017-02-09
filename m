From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: init at 4.2.0
Date: Thu, 09 Feb 2017 15:43:20 +0000
Message-ID: <22554.rc100335095@nixpkgs.nixlore.dev>
In-Reply-To: <22554.rc100325345@nixpkgs.nixlore.dev>
References: <22554@nixpkgs.nixlore.dev> <22554.rc100325345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22554#discussion_r100335095
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/google-play-music-desktop-player/default.nix b/pkgs/applications/audio/google-play-music-desktop-player/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -r ./usr/share $out
> +    cp -r ./usr/bin $out
> +
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +             "$out/share/google-play-music-desktop-player/Google Play Music Desktop Player"

Hmm.. I can't seem to get this working. [Here](http://lpaste.net/4557365007234367488) is the updated derivation after replacing `phases` with `dontBuild` and cutting out the manual patching.

First, it doesn't seem to be changing the interpreter, so nothing happens when I run it:
~~~bash
$ patchelf --print-interpreter $(which google-play-music-desktop-player)
/lib64/ld-linux-x86-64.so.2
~~~

If I add that manual step back in, then it can't find the libraries:
~~~bash
$ google-play-music-desktop-player
google-play-music-desktop-player: error while loading shared libraries: libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory
~~~

Am I doing something wrong?

In case you didn't notice, this is a pre-built binary. The Spotify package was doing something similar, but then they may have other reasons for manual patching.
