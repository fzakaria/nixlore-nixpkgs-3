From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/maintainer-list.nix: add PGP/GPG fingerprints
Date: Wed, 23 Jan 2019 02:51:05 +0000
Message-ID: <47663.c456649060@nixpkgs.nixlore.dev>
In-Reply-To: <47663@nixpkgs.nixlore.dev>
References: <47663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47663#issuecomment-456649060
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this can be merged as is, but I fear if we do that people will start treating this file as a source of truth for keys, which, I think, is bad if we only list the keys there and nothing else.

Sure, we can require git commit signature as @joachifm said, but that's a bit hard to verify automatically. Ideally, I think, we want this file to be an input file for key signing parties. And nobody would want to semi-manually verify all the commits before each party. Surely, people will get lazy.

So, I think, at least some self-signature hackery as above https://github.com/NixOS/nixpkgs/pull/47663#issuecomment-427241279 is required. Those values are easy to verify with a simple script (I planned to write it, but got sidetracked by other stuff), but, true, they are a bit large.

So, I'd like to hear some feedback on that issue before merging this.

If we do those signatures then the question of what exactly should be signed and in what format is also relevant.
