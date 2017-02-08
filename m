From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: init at 4.2.0
Date: Wed, 08 Feb 2017 14:26:21 +0000
Message-ID: <22554.c278342539@nixpkgs.nixlore.dev>
In-Reply-To: <22554@nixpkgs.nixlore.dev>
References: <22554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22554#issuecomment-278342539
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few newbie questions:

- I was able to use both `wrapProgram` and `patchElf --set-rpath` to point to the correct libraries. Which method is preferred?

- It doesn't seem to make a difference whether I run the pre/post hooks or not. Should I skip calling them?

- The `$out` directory doesn't seem to exist at the start of the `installPhase`. Do I need to create it myself with `mkdir`, or is there a cleaner way? I thought maybe the `preInstall` hook would do this for me, but that doesn't seem to be the case. Perhaps some derivations don't need a directory, and this is by design?

- Both `${stdenv.glibc}/lib/ld-linux-x86-64.so.2` and `$(cat $NIX_CC/nix-support/dynamic-linker)` worked as arguments to `--set-interpreter`. Which one is preferred?

- There are also i686 and darwin binaries for Google Play Music Desktop Player. Is it OK to skip them for now? I don't have a way of testing on those platforms.
