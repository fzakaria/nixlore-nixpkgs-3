From: "xplat" <xplat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: debian-style version comparison
Date: Thu, 30 Aug 2018 23:46:05 +0000
Message-ID: <45801.c417503347@nixpkgs.nixlore.dev>
In-Reply-To: <45801@nixpkgs.nixlore.dev>
References: <45801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45801#issuecomment-417503347
X-GitHub-Login: xplat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell's package ecosystem has been able to be imported basically en masse to nixpkgs with only a bit of patching around the edges.  Something that has helped a lot with this is that the Haskell community has adopted a version numbering convention that is restrictive but widely compatible, consisting only of numbers and dots.

The Ocaml community made a different choice, and their tools and repositories such as OPAM use the more freeform Debian versioning convention, letting package authors choose more expressive version numbers but without as wide of compatibility.  It's a good question, and seemingly not widely agreed upon, how much nix expressions should assert to prevent bad builds (either from succeeding, or failing during realization), but this is the proper logic to do that, and unfortunately 'just use versionAtLeast and pray' fails even for core Ocaml ecosystem packages like jbuilder/dune.

That's my use case, is there a better way of handling it?
