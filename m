From: "jtobin" <jtobin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: 0.7.4 -> 0.8.0
Date: Fri, 26 Jul 2019 09:33:53 +0000
Message-ID: <65301.c515380618@nixpkgs.nixlore.dev>
In-Reply-To: <65301@nixpkgs.nixlore.dev>
References: <65301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65301#issuecomment-515380618
X-GitHub-Login: jtobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msutherl I think the CI error message might be a bit misleading; the overall check is an "output path comparison," but it doesn't seem to get far enough to actually check any output paths (which shouldn't be problematic).  The problem *appears* to be in importing the derivation retrieved via `fetchFromGitHub` -- but this seems to be a CI-only issue, because it works fine locally.

I'll take a look for other derivations in nixpkgs that use this kind of pattern and see if they have any information to add.
