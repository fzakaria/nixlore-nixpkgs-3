From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: TeX Live package xdvi-22.87.03 is missing hash!
Date: Thu, 14 Dec 2017 18:03:58 +0000
Message-ID: <32661.c351789892@nixpkgs.nixlore.dev>
In-Reply-To: <32661@nixpkgs.nixlore.dev>
References: <32661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32661#issuecomment-351789892
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While adding the missing hash is straightforward, the real problem is sorting out how this wasn't included in the fixedHashes.nix generated hashes.

Looks like the problem is due to this: https://github.com/NixOS/nixpkgs/blob/5b42c6f196d976d176fe73cdf8beb5420291c489/pkgs/tools/typesetting/tex/texlive/default.nix#L71

In which we remove xdvi from `collection-basic` and into `collection-genericextra`.  Except `collection-genericextra` no longer exists!

I'm not sure how this isn't an evaluation error, but regardless the question becomes what collection xdvi should belong to.

The closest replacement I see is `collection-plaingeneric`, but since that's included in even `scheme-minimal` it doesn't seem like we'd be accomplishing much.

Thoughts? Perhaps we just leave xdvi in `collection-basic`?
