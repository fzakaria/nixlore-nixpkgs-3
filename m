From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Sun, 23 Aug 2015 15:56:08 +0000
Message-ID: <8299.c133869057@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-133869057
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a few major changes, summary:
1. Create a separate `steamPackages` scope to hide everything but `steam-chroot` package.
2. Split `steam-runtime` by architectures.
3. Move all runtime building logic to `steam-runtime-wrapped`, which:
   - Goes though all given paths (usually runtime + a bunch of our packages) in a given order.
   - For each package it adds each file only if it does not exist in defined set of possible paths (i.e. "lib", "lib/x86_64-linux-gnu" etc for libraries, "bin" and "usr/bin" for binaries)
4. Use built that way runtime in the chroot though STEAM_RUNTIME variable.

It works very nice for me (I haven't noticed any regressions from @hrdinka's work) and should be better in terms of compatibility with Runtime. Please, test and comment!
