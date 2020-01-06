From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell/with-packages-wrapper.nix: install "doc" outputs
Date: Mon, 06 Jan 2020 22:50:52 +0000
Message-ID: <76842.c571350666@nixpkgs.nixlore.dev>
In-Reply-To: <76842@nixpkgs.nixlore.dev>
References: <76842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76842#issuecomment-571350666
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Why is this trying to use ghc-8.6.3 (and not the latest version of ghc, 8.6.5)?  Is this PR branched off of an old version of nixpkgs?  Could you rebase it on top of the current master?

Yeah this was based off of `git merge-base origin/release-19.03 origin/release-19.09` so that it can be merged into master, release-19.09 and release-19.03. It definitely can be rebased, but ideally this fix would be merged into all three branches.

> 2. It is probably bad that this is failing, right?

Yeah this is definitely an oversight. It looks like it is a result in moving from symlinkJoin to buildEnv.
