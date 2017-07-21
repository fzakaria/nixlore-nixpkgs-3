From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: SHELL being prepended to makeFlags everytime buildPhase is called
Date: Fri, 21 Jul 2017 17:18:00 +0000
Message-ID: <27533.c317060154@nixpkgs.nixlore.dev>
In-Reply-To: <27533@nixpkgs.nixlore.dev>
References: <27533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27533#issuecomment-317060154
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But there are other reasons to call `make` than `buildPhase`, like `checkPhase` and `installCheckPhase`, where the `$NIX_BUILD_CORES` logic is currently copypasted.

Also there are 40+ calls to make in individual packages that manually pass `-j $NIX_BUILD_CORES` but no `-l $NIX_BUILD_CORES`, which is suboptimal (`git grep 'make.*NIX_BUILD_CORE'`).
