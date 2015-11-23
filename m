From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Paket2Nix-1.0.2.0
Date: Mon, 23 Nov 2015 13:19:03 +0000
Message-ID: <11158.c158931534@nixpkgs.nixlore.dev>
In-Reply-To: <11158@nixpkgs.nixlore.dev>
References: <11158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11158#issuecomment-158931534
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mean that `paket2nix` should produce a derivation that builds from source, I meant that those derivations that end up in `pkgs/top-level/dotnet-packages.nix` should be preferrably built from source, but if it's easier to include some binaries that's probably acceptable too.

Re exact location of tiles, I'll let @lethalman opine. He liked having it all in one file.

Feel free to upgrade anything in dotnet packages. If an upgrade breaks a dependent package, then we'll have to create a pinned version of the required library, but until then the default assumption is that we can use the latest stable version for everything.
