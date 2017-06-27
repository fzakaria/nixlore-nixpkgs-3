From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: split off perl-dependent components of groff?
Date: Tue, 27 Jun 2017 13:58:55 +0000
Message-ID: <26892.c311366725@nixpkgs.nixlore.dev>
In-Reply-To: <26892@nixpkgs.nixlore.dev>
References: <26892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26892#issuecomment-311366725
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does one add a `buildInput` (e.g., `perl`) to only *one* of the outputs for a multi-output derivation? I didn't see anything about the [multiple outputs section of the Nixpkgs manual](http://nixos.org/nixpkgs/manual/#chap-multiple-output). Will Nix just figure out that there are references to a `perl` binary in one of the outputs and not the other?

I also don't fully understand why `groff` pulls `perl` into its closure at all with the current package definition-- I can see that `perl` is needed, but it's only listed as a `nativeBuildInput`. How come it gets included in the closure for `groff`? I thought that was runtime dependencies only.

From [Section 3.3 of the Nixpkgs manual](http://nixos.org/nixpkgs/manual/#ssec-stdenv-attributes):

> nativeBuildInputs
>
>    A list of dependencies used by the new derivation at build-time. I.e. these dependencies should not make it into the package's runtime-closure, 

But binaries in the `groff` package are full of patched `perl` shebangs, even though `perl` is only present as a `nativeBuildInput`.  Is this how it is supposed to work?
