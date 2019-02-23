From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot cross-build Haskell-OpenGL for Android
Date: Sat, 23 Feb 2019 00:46:39 +0000
Message-ID: <56121.c466596809@nixpkgs.nixlore.dev>
In-Reply-To: <56121@nixpkgs.nixlore.dev>
References: <56121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56121#issuecomment-466596809
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle it can be made to work, as this docker-based project shows: https://gitlab.com/alleycatcc/haskell-android-sdl (the [demo](https://gitlab.com/alleycatcc/sdl-gles-cairo-demo/blob/master/sdl-gles-cairo-demo.cabal) depends on the Haskell `OpenGL` version)…

ah, and there I find an interesting bit of information: The Haskell OpenGLRaw package has a flag `-fosandroid` that ought to be enabled on android.

There is also `-fusegles2` – “Use OpenGL ES 2.x instead of OpenGL ES 3.x on Android”

The file https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/hackage-packages.nix does not make any provision to set that flag. So maybe that would help.

@peti, you seem to be an expert on this: Is there a way to set these flags correctly when building for Android? Would this prevent the android build from pulling in Mesa?
