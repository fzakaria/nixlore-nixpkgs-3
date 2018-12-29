From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sat, 29 Dec 2018 21:38:03 +0000
Message-ID: <52255.c450521802@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-450521802
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, if you wanna be pragmatic about the elf thing, you could use `stdenv.hostPlatform.parsed.kernel.execFormat == stdenv.lib.systems.parse.execFormats.elf`

(I'm not sure if `hostPlatform` or `targetPlatform` or `buildPlatform` is wanted here though)

And @GrahamcOfBorg does a merge to the base branch first before doing its checks, maybe that's why.
