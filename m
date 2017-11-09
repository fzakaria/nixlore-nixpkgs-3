From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Thu, 09 Nov 2017 00:41:15 +0000
Message-ID: <30882.c343009883@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#issuecomment-343009883
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis sure, I was thinking of going through all of them anywas

> - Package maintainers have to adapt their `doCheck` to assert `host==build` or blacklist tests not cross-compiling

https://github.com/NixOS/nixpkgs/issues/30437 is for this

> - Package maintainers of Autoconf-based packages need to be aware of the `autoreconfHook`

That hook already exists, to be clear. I suppose its just being added if sufficient support for the host platform we're building for postdates the version of autoconf originally used with the package. In theory this applies to native compilation on that same platform, too?

> - Package maintainers of packages with assembler-generating configure code should be aware of how to manage their build process for cc, e.g. libgcrypt/mpi

I'm not sure what's going on with this, but for code stuff built on the fly in general:
```nix
{
  depsBuildBuild = [ buildPackages.stdenv.cc ];
  nativeBuildInputs = [/* libraries needed by code gen tools */];
  buildInputs = [ /* libraries needed at run time */ ];
}
```

> - Package maintainers need to be aware when to use `configurePlatforms`, e.g. guile

This should only be compilers, which are rare, hopefully.

> - Educate maintainers not to hardcode usage of tools from the GNU Toolchain, eg. ar

Indeed! haha. And have them don't do `LD ?= $(CD)`! 

> A pattern of manual configureFlags/makeFlags wiring seems to emerge in some packages, e.g. gnu-efi: makeFlags and lzip: configureFlags, which seems a brittle approach by not using our wrapper?!?

Yeah. Thankfully, many non-autoconf packages also support these env vars, but yes not all do. I hope that if we always prefix the binaries however, a lack of this stuff will break on cross and native alike, making this impossible to slip through the cracks.

> - Manual -rpath-link usage  

I hope those changes are no longer needed with @bgamari's clever patch of ld, partway through here.
