From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stern: build shell completion scripts even when cross-compiling
Date: Mon, 26 Nov 2018 22:10:11 +0000
Message-ID: <51075.r178525030@nixpkgs.nixlore.dev>
In-Reply-To: <51075@nixpkgs.nixlore.dev>
References: <51075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51075#pullrequestreview-178525030
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I wanted to check whether the output only references cross binaries, but failed due to another problem.
Cross build seems to fail to build `go` at this time. After merging master, I tried

    nix-build --expr '(import ./. { crossSystem = (import ./lib).systems.examples.aarch64-multiplatform; })' -A stern

**However**, by running the command (`--completion` etc) by hand, I could confirm that it does not reference any store path! :fireworks:

Reviewed-by: roberth <roberth@users.noreply.github.com>
