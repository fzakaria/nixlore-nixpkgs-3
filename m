From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup: Process dependencies before dependents
Date: Mon, 13 Nov 2017 05:24:40 +0000
Message-ID: <31414.c343817518@nixpkgs.nixlore.dev>
In-Reply-To: <31414@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414#issuecomment-343817518
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the last build failed because of uses of `addToSearchPathWithDelimiter`. I renamed `addToSearchPath*` to `appendToSearchPath` across the board to be explicit and consistent, avoiding the undefined function problem in the process. This does break the the interface, but as those functions aren't really documented anywhere I hope there was no expectation of stability.

Additionally, I changed some `appends*` to `prepends*` to match the new near-opposite order dependencies are accumulated as. I think there's a good chance that fixes the only potential breakage this PR introduces. [The Nixborg packages were not affected by this either way as the first hydra evaluation shows, oh well.]

Still hoping to merge this tomorrow, but I'll understand if this change to the PR means people need more time to review. I have reorganized commits so the history still tells a clear story.
