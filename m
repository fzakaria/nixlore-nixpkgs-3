From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.28.1 -> 0.29.0
Date: Tue, 03 Sep 2019 10:27:06 +0000
Message-ID: <67835.c527400405@nixpkgs.nixlore.dev>
In-Reply-To: <67835@nixpkgs.nixlore.dev>
References: <67835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67835#issuecomment-527400405
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's odd, #66718 solved the similar issue for me with bazel 0.28.1. I see how [c481351](https://github.com/NixOS/nixpkgs/commit/c4813515ca34e7f2aef73280646c94c4c1b0eb86) is related. But, it seems that another change in Bazel 0.29 triggers this issue in combination with [c481351](https://github.com/NixOS/nixpkgs/commit/c4813515ca34e7f2aef73280646c94c4c1b0eb86).
> 
> With bazel 0.28.1 from nixpkgs before or after [c481351](https://github.com/NixOS/nixpkgs/commit/c4813515ca34e7f2aef73280646c94c4c1b0eb86)? I initially thought that the issue was in bazel 0.29, but when I updated rules_haskell to use latest nixpkgs (including bazel 0.28.1 and [c481351](https://github.com/NixOS/nixpkgs/commit/c4813515ca34e7f2aef73280646c94c4c1b0eb86)), I had the same issue.

After https://github.com/NixOS/nixpkgs/commit/c4813515ca34e7f2aef73280646c94c4c1b0eb86, #66718 directly addresses a change from that commit. 

> Not yet, that's indeed a good idea. However I'm afraid of the semantic. The point of [c481351](https://github.com/NixOS/nixpkgs/commit/c4813515ca34e7f2aef73280646c94c4c1b0eb86) was exactly to avoid an hardcoded python interpreter and instead rely on `PATH` detection, which seems to be the bazel semantic.

Yes, that's what I meant by
> However, I'm not sure how that plays with Python 2 vs. 3.

Modifying the Bazel default config to provide a better substitution for `%python_binary%` might be more in line with that.
