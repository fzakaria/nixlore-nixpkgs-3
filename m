From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposed plan to package the dotNET ecosystem in Nix [Discussion]
Date: Fri, 22 May 2015 16:22:18 +0000
Message-ID: <7938.c104703660@nixpkgs.nixlore.dev>
In-Reply-To: <7938@nixpkgs.nixlore.dev>
References: <7938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7938#issuecomment-104703660
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, it does get things up and going quickly.

The mono build works, but it is using an old improperly built llvm build. Unfortunately mono is not compatible with upstream llvm and they have their own fork that is poorly maintained and shouldn't be enabled by default (for comparison, no other distro even ships llvm support for mono of any kind, they rely on mono's internal JIT implementation).  I mainly am just cleaning a lot of little things where necessary (not just mono) and updating the mono-llvm build that is a year out of date.

Mono and and gtk-sharp are also generating invalid pkgconfig files that I am going to fix too.
