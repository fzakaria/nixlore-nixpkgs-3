From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sat, 30 Dec 2017 19:22:45 +0000
Message-ID: <33057.c354563632@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-354563632
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The laziness will be useful elsewhere as well &ndash; for example ATM you can't even inspect `meta` without running the platform/brokenness/... checks.  Over long term, it might be best to have some interface to nix (maybe like the suggested `pkg.strict`), assuming we still want a well-behaved function listing all "available" packages.

So, what is your desired plan of action for this? Should I just add `.strict` into this patchset and then make a PR for `nix` with a patch to `nix-env` or what?
