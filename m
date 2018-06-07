From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Thu, 07 Jun 2018 02:21:24 +0000
Message-ID: <41589.c395271671@nixpkgs.nixlore.dev>
In-Reply-To: <41589@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#issuecomment-395271671
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand. The unwrapped version cannot be used outside of nixpkgs since it doesn't have the c++ standard library, so that wouldn't help? Do you mean nixpkgs should use the unwrapped one everywhere, and then we can make the wrapped one work outside of nixpkgs?

Ok that's true w.r.t. to c++ being missing. The wrapped version is meant to only be run in mkDerivation & nix-shell. There are many hacks that we apply that are pretty specific to Nixpkgs & it's possible that with some work we can get it to work correctly, but I've never used it that way. My understanding is that the "unwrapped" clang should be identical to what you would get in any other package manager but it's possible that the missing libc++ will be an issue. We may need a different wrapper to make it behave like a normal c++ compiler.
