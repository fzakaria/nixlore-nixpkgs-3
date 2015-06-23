From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added popcorntime package
Date: Tue, 23 Jun 2015 20:02:05 +0000
Message-ID: <8423.c114624694@nixpkgs.nixlore.dev>
In-Reply-To: <8423@nixpkgs.nixlore.dev>
References: <8423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8423#issuecomment-114624694
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Good catch. I've fixed the comment in the popcorntime-source branch, but have reset this PR to the popcorn-binary branch. There are 3 votes for using the binary package. What is your opinion?

@offlinehacker Running npm install on dynamic versions goes against the philosophy of Nix to make things reproducible I guess. What would be really nice is if npm could export all of its to-be-installed packages and versions and we can use that export, combined with package.json to install all the static versions. One hash for the whole node_modules is enough in that case..... still though, that's only for npm, bower would need a similar feature... are there more package managers like these?

Anyway, this is exactly what we've talked about before, so I'll reference https://github.com/NixOS/npm2nix/issues/25 for completeness' sake ;)
