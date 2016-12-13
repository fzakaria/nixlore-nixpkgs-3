From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis build fails more often than it doesn't
Date: Tue, 13 Dec 2016 05:37:04 +0000
Message-ID: <6652.c266649126@nixpkgs.nixlore.dev>
In-Reply-To: <6652@nixpkgs.nixlore.dev>
References: <6652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6652#issuecomment-266649126
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, some notes on Travis issues from (https://travis-ci.org/NixOS/nixpkgs/pull_requests):

- Nox-review shouldn't bite off more than it can chew (https://travis-ci.org/NixOS/nixpkgs/jobs/183271042)
   - perhaps just don't build more than ~20 dependencies? (could cause false positives)
- Changes to the stdenv is probably always going to cause headaches
- When Hydra binary cache gets behind, Travis tries to build them
  - maybe rebase on last fully built evaluation? (could break some PRs that depend on new stuff)
- Travis sets hard limit of 4MB log size that we frequently go over.
  - see NixOS/nix#443 for ideas
  - nox-review could try to build with "-Q"
