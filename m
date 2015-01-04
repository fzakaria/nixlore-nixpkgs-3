From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build GHC without GMP integer library
Date: Sun, 04 Jan 2015 01:44:51 +0000
Message-ID: <5493.c68617254@nixpkgs.nixlore.dev>
In-Reply-To: <5493@nixpkgs.nixlore.dev>
References: <5493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5493#issuecomment-68617254
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti the buildInputs need to change to use integer-simple instead of integer-gmp for the derivations. There's usually also flags such as `-finteger-simple` or `-fuse-integer-simple` which need to be used to toggle the dependencies. Not sure if hackage2nix can handle that, but would be good if we could make the derivations be parameterised with what the .cabal files has in conditionals.
