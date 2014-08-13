From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build some heavy packages with GHC 7.6.3 as well
Date: Wed, 13 Aug 2014 10:42:20 +0000
Message-ID: <3559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3559
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we have moved on to 7.8.3, 7.6.3 is still a popular version that many people expect packages to compile against. It'd be great if we could ask Hydra to still build a few popular packages for those who need them, with priority on those that require a considerable amount of computing power.

Main candidates are `lens` and `haskell-src-exts` but I can probabaly pull up few more if the response is positive. Notably, I think things like `Agda` are not good candidates simply because not much other software depends directly on it, even though they are demanding to build so it is likely waste of resources to build it with 7.6.3. 

What do you think? 

An easy way to pick popular packages is to check http://packdeps.haskellers.com/reverse .

The main problem of course is that we don't really maintain the 7.6.3 stuff. For example, `lens-4.3.3` won't compile because it depends on newer `aeson` and `scientific` than those specified in `haskell-defaults` even though if the versions are bumped then it should work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3559
