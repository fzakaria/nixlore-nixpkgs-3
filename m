From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document why there is no JRE or a jre_headless for java derivations after 8
Date: Thu, 14 May 2020 05:39:31 +0000
Message-ID: <79490.c628399002@nixpkgs.nixlore.dev>
In-Reply-To: <79490@nixpkgs.nixlore.dev>
References: <79490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79490#issuecomment-628399002
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also encountered this issue today when I noticed an end user java based program I use references all of `openjdk11` which is ~700Mb in size, whereas `jre8` is ~100Mb in size.

@asbachb:

> Basically there is no jre variant of openjdk11 at all.

Could you please elaborate on this? I mean, in `all-packages.nix`, `jre8` is just a reference to `opendjk8.jre` which is just an output:

https://github.com/NixOS/nixpkgs/blob/90c0191735bc729acd36e4ba72ef3ffd88f679c6/pkgs/development/compilers/openjdk/8.nix#L83-L84

And in `installPhase`, it is used via `$jre` (vs `$out`). Perhaps this approach could be used for all versions of `opendjk`?
