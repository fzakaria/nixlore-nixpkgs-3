From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Thu, 19 Feb 2015 04:07:23 +0000
Message-ID: <6390.c74996422@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-74996422
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue today, the problem is that ghc is hardcoded to use the nix-built `clang-wrapper`, which is patched to not look in `/usr/include`, but ghc doesn't tell clang where to find `math.h`.

As a temporary workaround you can `export NIX_CFLAGS_COMPILE="-idirafter /usr/include"`, but this is very un-nixlike.

@peti @copumpkin I think the long-term solution is to add `darwin.libsystem` as a `propagatedBuildInput` (and perhaps `propagatedUserEnvPkg`?) to ghc.
