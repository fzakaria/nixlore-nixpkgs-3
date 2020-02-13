From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xapps: move gobject-introspection to buildInputs
Date: Thu, 13 Feb 2020 09:44:20 +0000
Message-ID: <79780.c585639200@nixpkgs.nixlore.dev>
In-Reply-To: <79780@nixpkgs.nixlore.dev>
References: <79780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79780#issuecomment-585639200
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The distinction between `buildInputs` and `nativeBuildInputs` stems out from the fact that the packages are built and run on different computers. The computers are usually running on the same platform but that does not have to be the case (see [_cross-compilation_](https://en.wikipedia.org/wiki/Cross_Compiler)).

The build-time platform uses dependencies `nativeBuildInputs`, while run-time platform those from `buildInputs`. For historical reasons, by default, Nix will make `buildInputs` available at build time as well when one is not cross-compiling but proper expressions should distinguish between build-time and run-time environment.
