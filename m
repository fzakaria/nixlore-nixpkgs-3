From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Simple change to `mkDerivation` to make it hard to accidentally get a huge closure
Date: Tue, 09 Feb 2016 19:46:09 +0000
Message-ID: <12898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12898
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking of adding a simple flag to the generic `mkDerivation` called `allowCcDependency` (better names welcome), to prevent accidental dependencies on `gcc`/`clang`. The idea would be to have it add `stdenv.cc` to `disallowedReferences` by default, unless `allowCcDependency` is turned on for that particular package.

The reasoning is that very few packages actually need to retain a runtime dependency on the compiler that produced them, and we've had a few instances in the past where we accidentally ended up with huge closures because of that. If people support this idea, I'd submit a PR with the flag and set the flag in all packages that appear to need it.

I'm fine with treating the compiler specially because first, it's an "implicit" dependency you get through the stdenv, and second because it tends to be huge compared to other dependencies. Going forward, I'd like to think of other ways to prevent accidental dependencies on other undesired packages.

I'm tagging with `closure-size` because it's related to the need for smaller closures, but doesn't actually depend on anything in that branch.

cc @vcunat 

https://github.com/NixOS/nixpkgs/issues/5895

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12898
