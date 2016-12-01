From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages that depend on JVM fail to build: "missing C library: jvm"
Date: Thu, 01 Dec 2016 18:31:17 +0000
Message-ID: <20669.c264253702@nixpkgs.nixlore.dev>
In-Reply-To: <20669@nixpkgs.nixlore.dev>
References: <20669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20669#issuecomment-264253702
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The attribute `extraLibraries` is obsolete and should no longer be used. `librarySystemDepends` is the proper new attribute to use instead.

Packages listed in `librarySystemDepends` have `--extra-lib-dirs` and `--extra-include-dirs` flaga generated for them automatically, but unfortunately this doesn't work for the jvm because its headers and libs reside in strange locations that don't match what we normally expect.

I've committed https://github.com/NixOS/cabal2nix/commit/84cfd79b3682a17d02182db321733ec913101248 to remedy the `jvm = null` argument to the expression, but we'll still need some solution for finding out the proper lib path in a portable way that doesn't make too many assumptions about the version of the JDK people are using.
