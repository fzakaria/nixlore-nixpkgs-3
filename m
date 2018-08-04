From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b2sum: init at 20160619
Date: Sat, 04 Aug 2018 20:08:03 +0000
Message-ID: <44459.c410474470@nixpkgs.nixlore.dev>
In-Reply-To: <44459@nixpkgs.nixlore.dev>
References: <44459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44459#issuecomment-410474470
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> algorithm flexibility

I don’t think that the “crypto algorithm flexibility is bad” argument can be used in this case. This sort of tools most of the time is used for hash _verification_, not generation and when a user has to verify a hash, they have no choice which algorithm to use. In this specific case it is not an issue at all, simply because the tool does not explicitly ask the user to pick an algorithm, it has the right one as the default.

> coreutils in stdenv

The fact that `coreutils` is in `stdenv` doesn’t mean that it is in the user’s profile. If I need to compute `b2sum` frequently and want it in my path, you are essentially suggesting that I replace _all_ my core command line tools with the ones from Linux (or use some tricks to add only one binary from `coreutils` to path).

Let me explain how this PR happened. I needed to compute a blake2 hash of a file, so I check that `shasum` that I have doesn’t support it, googled `shasum blake` and all the links I found were to this implementation. Obviously, I became happy that there exists not just some third-party utility, but an actual reference implementation, so naturally I decided I will use it, so I checked whether it was in `nixpkgs` and created an expression myself. I can easily imagine other users following the same path. I should say that when looking for this tool I couldn’t even imagine that it was reimplemented in `coreutils` and I have to make a confession: even now, when I know that it is there, I have really hard time trying to imagine a reason for reimplementing it in `coreutils` instead of using this small reference implementation.

_Update:_ I have looked up the discussion in the mailing list and apparently the reason was “we already have `md5sum` and it is bad”. And it is not a reimplementation, it is the exact same code. In my opinion, the fact that the developers of `coreutils` decided to include a copy of some tool in their package is irrelevant to the question of inclusion of this tool in `nixpkgs`.
