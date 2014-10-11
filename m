From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Generalize GHC to haskellCompiler in the Haskell infrastrucutre of Nix.
Date: Sat, 11 Oct 2014 21:55:03 +0000
Message-ID: <4476.c58765949@nixpkgs.nixlore.dev>
In-Reply-To: <4476@nixpkgs.nixlore.dev>
References: <4476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4476#issuecomment-58765949
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's hard to judge whether the generalization is useful and appropriate without seeing an actual use case for the generalization.

I really think you should start by making the simplest possible builder for haste, ghcjs, etc. in a way that touches no other existing code. Just duplicate those parts that are required. It doesn't matter, as long as your changes have some observable purpose, i.e. they build actual packages. _After_ those mechanism are in place, we can meaningfully worry about a proper architecture that unifies those types of builds.
