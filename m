From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: init at 4.2.0
Date: Thu, 09 Feb 2017 15:00:43 +0000
Message-ID: <22554.c278666876@nixpkgs.nixlore.dev>
In-Reply-To: <22554@nixpkgs.nixlore.dev>
References: <22554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22554#issuecomment-278666876
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to use both wrapProgram and patchElf --set-rpath to point to the correct libraries. Which method is preferred?

This is up to you. ;) Looks fine with wrapProgram IMHO.

> It doesn't seem to make a difference whether I run the pre/post hooks or not. Should I skip calling them?

These are only defined by your derivation, so if you don't use them because you override the installPhase, you can skip those. Note that, however, one might want to override this derivation and add pre or post install hooks, so it could make sense to keep them. We don't have a policy for that. For this package it probably doesn't make sense.

> The $out directory doesn't seem to exist at the start of the installPhase. Do I need to create it myself with mkdir, or is there a cleaner way? I thought maybe the preInstall hook would do this for me, but that doesn't seem to be the case. Perhaps some derivations don't need a directory, and this is by design?

Yes, you have to create `$out` yourself. Regular build systems will use `install -D` which creates directories automatically. The hooks are not provided by stdenv.mkDerivation but are available for you to hook into the phases if you don't want to override them.

> Both ${stdenv.glibc}/lib/ld-linux-x86-64.so.2 and $(cat $NIX_CC/nix-support/dynamic-linker) worked as arguments to --set-interpreter. Which one is preferred?

The latter is preferred because it refers to the right linker for the platform this package will be built on.

> There are also i686 and darwin binaries for Google Play Music Desktop Player. Is it OK to skip them for now? I don't have a way of testing on those platforms.

Yup, that's fine.
