From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Sun, 06 Dec 2026 18:41:47 +0000
Message-ID: <598316.c7462711758@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316#issuecomment-7462711758
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206184147.68wJNPgesS0ct6Ggfc9yxNvK5MqVaW36eIXmWzN75eA@z>

Note that none of this is blocking, and am mostly just letting my thoughts be released to the wild. I think this PR is an improvement over what is done currently. 

I have been slowly working on reducing the usage of other instances of Nixpkgs within the package set: pkgsStatic & pkgsCross. Reasons being: Nixpkgs is single-target so using them can often have strange side-effects, slow down of eval due to needing to instance a new Nixpkgs, and in some cases it is just wrong. 

The main weird package is this one, Wine. Wine is Linux package, but requires a Windows toolchain. In my view having a top-level mingw package isn't great, and would prefer to see it under `pkgsCross.mingw-msvcrt-x86_64.llvm` so that people are not encouraged to use it. 

The ideal scenario (in my mind) would be we build the Windows packages needed for wine with `release-cross`, the native components with the base package set, then have a package that isn't built with Hydra that combines them. That makes sure that all the package sets are separated. This is what is done with the wasm tree-sitter packages for nvim & with Navidrome plugins.
