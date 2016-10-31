From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops deployment builds "all-cabal-hashes" repository for callHackage on the remote machine
Date: Mon, 31 Oct 2016 19:47:21 +0000
Message-ID: <20012.c257399764@nixpkgs.nixlore.dev>
In-Reply-To: <20012@nixpkgs.nixlore.dev>
References: <20012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20012#issuecomment-257399764
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Non-determinism is very hard to reproduce 😉 . The fact that all-cabal-hashes is non-deterministic is obvious from its source! I'm merely suggesting that we just do what nix normally encourages and actually be deterministic like we should.

@peti and I discussed this on #nixos IRC a couple days ago and people were expressing concern that all-cabal-hashes (and therefore `callHackage`) is not deterministic. We concluded that it was sort of "ok" since it would still end up resulting in the same artifacts even though it would actually do work in the process. This issue is meant to point out that we really need to change all-cabal-hashes to be deterministic after all.
