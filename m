From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/stdenv/generic/setup.sh taints PATH with unexecutable binaries during cross build
Date: Thu, 13 Apr 2017 18:12:07 +0000
Message-ID: <21191.c293978992@nixpkgs.nixlore.dev>
In-Reply-To: <21191@nixpkgs.nixlore.dev>
References: <21191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21191#issuecomment-293978992
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should crossDrvs ever even get added to stdenv's `PATH`? I can't imagine a situation where you'd want potentially binary-incompatible executables in the `PATH`. The only difficulty might be in separating the `crossDrv`s from `nativeDrv`s in `pkgs/stdenv/generic/setup.sh`.

In case there is another reason, here are some potential solutions:

 * Add a flag named `dontClobberNativePath`, defaulting to `true` for every derivation, that would turn on collision-checking for every `/bin` added to stdenv's `PATH`, eliding any `buildInputs` that provide binaries already part of stdenv
 * In stdenv, instead of blindly including all `buildInputs`'s `/bin` dirs, use a `stdenv-path` derivation that allows control over every binary put into `PATH`, by using a single `/bin` dir full of symlinks, akin to `buildEnv`
 * Add `excludeStdenvInputs`/`excludeBuildInputsFromStdenv` where one could list `buildInputs` like `[ xz coreutils ]` etc, such that they do not get included in stdenv's `PATH` at build-time, but are still available at run-time (e.g. for packages that exec them).
