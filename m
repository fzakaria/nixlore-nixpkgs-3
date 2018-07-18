From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [haskell/generic-builder] windows always has an active library
Date: Wed, 18 Jul 2018 08:14:15 +0000
Message-ID: <43712.c405848562@nixpkgs.nixlore.dev>
In-Reply-To: <43712@nixpkgs.nixlore.dev>
References: <43712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43712#issuecomment-405848562
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, fair point, this is a rather confusing PR. And I'm not even happy with it.

Here's the underlying issue: nixpkgs assumes that there is a library if it's either dynamic, or static, or profiling; and it's a library to begin with. This however is not correct. You can have a library that is neither `--enable-static`, nor `--enable-shared`. That is you end up with a library that is just a collection of obejct files as well as an aggregated archive.

The underlying issue is that `--enable-static` with `cabal` passes `-staticlib` to ghc, and `-staticlib` does not work on windows, and as such you can't set `enableStaticLibraries`, but at the same time if you don't want `enableSharedLibraries`, you end up with **empty** libraries, which is certainly not what you want.
