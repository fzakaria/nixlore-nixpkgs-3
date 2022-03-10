From: "klarkc" <klarkc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Thu, 10 Mar 2022 14:12:48 +0000
Message-ID: <38635.c1064106332@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-1064106332
X-GitHub-Login: klarkc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately Nix is not a simple package manager: it implements a lazy purely functional language, the evaluation of which uses a lot of memory. It has some design issues that make it hard to reduce memory usage (in particular the use of a monolithic `pkgs` set combined with the `.override` feature makes garbage collection largely ineffective).

@edolstra I'm curious about this, has Nix language garbage collection and its inefficient, or it was not implemented because it's inefficient? I mean, Haskell GHC have garbage collection and Haskell is also a lazy purely functional language, and I normally don't see this kind of problem with Haskell compiled programs.
