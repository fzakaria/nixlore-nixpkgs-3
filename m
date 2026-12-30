From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Wed, 30 Dec 2026 00:48:07 +0000
Message-ID: <570177.c8205231157@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#issuecomment-8205231157
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae #566223 is included because all three PRs target `master` as a stack; once merged in order, each diff shrinks to its own step.

The goal here is to fix the `passthru.open` UX issue from #498612 and keep the userspace driver out of `pkgsLLVM`'s kernel package set, rather than rewrite everything at once. All compatibility aliases sit behind `config.allowAliases` so they can be dropped later, and I agree those non-kernel packages shouldn't depend on a specific driver version in the long run.
