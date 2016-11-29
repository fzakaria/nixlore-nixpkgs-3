From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages that depend on JVM fail to build: "missing C library: jvm"
Date: Tue, 29 Nov 2016 19:06:19 +0000
Message-ID: <20669.c263666167@nixpkgs.nixlore.dev>
In-Reply-To: <20669@nixpkgs.nixlore.dev>
References: <20669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20669#issuecomment-263666167
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after poking around a bit, it looks like `${pkgs.openjdk}` on MacOS is the same as `${pkgs.openjdk}/lib/openjdk/` on NixOS, so `--extra-lib-dirs=${pkgs.openjdk7}/jre/lib/server` worked.

I ran into a different error, but I think it's specific to the `jni` package.

Still, this leaves the question of how Haskell packages like this should be handled in general.
