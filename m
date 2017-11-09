From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.7 -> 1.8
Date: Thu, 09 Nov 2017 18:18:56 +0000
Message-ID: <31392.c343244121@nixpkgs.nixlore.dev>
In-Reply-To: <31392@nixpkgs.nixlore.dev>
References: <31392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31392#issuecomment-343244121
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej Autoreconf can run arbitrary programs: in this case it's `texinfo`. We can't add each and every one into `stdenv`.

> If we were to use autoreconf for all autotools based projects by default, we should detect and run it in stdenv/generic/setup.sh, because otherwise it becomes an ugly and laborious style requirement. 

It isn't the case with `cmake`, or any other build system generator, though. Why Autotools should be any more special? Even `pkgconfig` is explicitly depended upon, and it's used in a very large number of derivations, more often than Autotools.

> Do we ask to add it? How do we justify this?

The same way we justify that packages should be built from source rather than patchelf'd. `configure.ac` might include constants that are resolved at build time that are different for Nix, for example see https://github.com/NixOS/nixpkgs/pull/31094/commits/a63ce6a40fd7d219e610a9332305d0a3eccccfb8 (and https://github.com/ibus/ibus/blob/master/configure.ac#L434). In this case, the pre-generated `./configure` script was rather heavily patched, while it could have been just rebuilt.

Being able to override a derivation with a patch is also important, and not running `autoreconf` hinders that.

More or less, it is the same value proposition as binary-based vs source-based distribution, if only less pronounced. Using a prebuilt configure script for a build system gets most of the way to building from source, but not all the way there.

Also see Debian policy and rationale on autoreconfing packages: https://wiki.debian.org/Autoreconf
Notice that cross-architecture compatibility is a major point in this rationale, which is a general theme with building from source.

Besides that, auditing generated artifacts is much harder than auditing manually written source code. This is a major point of open-source software being superior.

And see my point in previous comment about not being able to use trunk/master as source. This is very important as these may contain features/fixes that user might want to have right now (happens all the time when someone reports a bug and it gets fixed, but they don't want to wait until the next release).
