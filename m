From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ofborg eval
Date: Sun, 11 Aug 2019 22:46:25 +0000
Message-ID: <66495.c520267465@nixpkgs.nixlore.dev>
In-Reply-To: <66495@nixpkgs.nixlore.dev>
References: <66495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66495#issuecomment-520267465
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally ofborg would evaluate both master and the (merged) PR, then it can detect:
- master broken, PR broken -> Eval was broken and PR doesn't fix it, hold on and evaluate again once a PR that fixes eval is merged
- master broken, PR works -> PR fixes eval, good to merge, trigger above
- master works, PR broken -> PR breaks eval, blocks merging
- master works, PR works -> PR doesn't break eval, good to merge
