From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Wed, 01 Sep 2021 01:07:47 +0000
Message-ID: <85542.c909777715@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-909777715
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we can avoid the full stage2 bootstrap for each intermediate rustc binary - i.e. use `x.py build` instead of `x.py dist` so that we build each rustcN+1 using a rustcN which was built by rustcN-1. In theory this could cut the build time of each rustc in the bootstrap chain by 50%, because only stage1 would be built. However, rustc documentation hints that there may be ABI issues, so I'd have to test it out to see if it works.

https://rustc-dev-guide.rust-lang.org/building/bootstrapping.html#stages-of-bootstrapping
