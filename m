From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building python3Packages.protobuf3_2 on OS X fails due to string include
Date: Mon, 19 Jun 2017 10:37:53 +0000
Message-ID: <26531.c309403038@nixpkgs.nixlore.dev>
In-Reply-To: <26531@nixpkgs.nixlore.dev>
References: <26531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26531#issuecomment-309403038
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also been bitten by this problem once:
https://github.com/NixOS/nixpkgs/issues/18729
The core problem is that setuptools pretty much ignores the difference between CC and CXX. This however is not a problem on a standard mac xcode installation, as both `clang++` and `clang` link the C++ standard library there.
However our nix-clang does not link against the C++ standard library (and probably should not) and that's why you will encounter this problem every once in a while when dealing with darwin and c++ python extensions.
I'm not an expert on the darwin-stdenv, so I wouldn't know how to fix this in a way that does not require hacking our ways around that problem.
To hack around this problem you simply have to grep the pythonPackages for `libcxx`. There are a few packages that use a workaround that involves adding `libcxx` to the C-compile flags:
See e.g. here: 
https://github.com/NixOS/nixpkgs/blob/6b999f3c42607342231b6fe119fcf0f934f40fd8/pkgs/development/python-modules/matplotlib/default.nix#L32
