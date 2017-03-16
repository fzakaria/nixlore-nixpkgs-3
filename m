From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.services.<foo>.path and buildInput hooks?
Date: Thu, 16 Mar 2017 19:10:28 +0000
Message-ID: <22498.c287161424@nixpkgs.nixlore.dev>
In-Reply-To: <22498@nixpkgs.nixlore.dev>
References: <22498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22498#issuecomment-287161424
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin This is a valid concern. It definitely applies to development environments: it would be nice if we could use the same mechanisms as we use for building the packages. However, there's multiple issues with this:

* a systemd service hould not run a in a "development environment", in my opinion. Services are a runtime construction. This is a lot more clear in the case of compiled languages: you don't need headers or pkgconfig files to run a c-based service, so you shouldn't run the build hooks for this stuff.
* sometimes, the mechanisms for finding dependencies etc used at build time are not really convenient to use if you don't use a script, so they would not be fit for interactive use or even just for use outside of the builder for this language (case in point: haskell at least used to pass explictly flags for every dependency in it's builder)
* using `withPackage`-like wrappers in the build has a cost, it results in more derivations or at least requires time to build the wrappers. These are not such a problem for usage in runtime environments.

But I don't think that a runtime-environment should be the same as a development/build-environment. For example, the issue you described does not only affect systemd units. There's lot's of other places where this would fail as well:

* you cannot place such a package in systemPackages and have it "just work"
* you cannot install such a package with nix-env easily.

I believe just running systemd services inside a build environment is not the solution here. It will perhaps fix this particular issue, but it leaves those other issues unsolved and also is kind of ugly because build environments are often not meant to exists for extended amounts of time (for example, they might create lots of temporary files etc)
