From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages: Fix linking to gmp library and cc
Date: Fri, 29 Mar 2019 12:05:12 +0000
Message-ID: <58319.c477974073@nixpkgs.nixlore.dev>
In-Reply-To: <58319@nixpkgs.nixlore.dev>
References: <58319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58319#issuecomment-477974073
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

State of builds:
- On x86_64, everything builds
- On aarch, there's lots of timeouts, but no failures
- For the usually succeeding effects, glfw, ... packages, on darwin the `contrib` dependency now failed, even though it succeeded when I told it to build it earlier.. It failed with the same error I encountered regarding `DecEq`, maybe an impurity? This is the check with idrisPackages.contrib failing as a dependency: https://github.com/NixOS/nixpkgs/pull/58319/checks?check_run_id=87664056, and this is the one where it succeeded standalone: https://github.com/NixOS/nixpkgs/pull/58319/checks?check_run_id=87621971. I doubt that the different master version at these different times would've had an influence. @grahamc Can you perhaps check what versions of macOS these two builds used?
- For the usually failing bi, config, ..., on darwin only two of them failed, soo success?
