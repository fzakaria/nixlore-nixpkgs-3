From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-uhc: remove package
Date: Wed, 13 Aug 2014 12:09:08 +0000
Message-ID: <3563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3563
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UHC has not seen commits since 2012. The first issue is that it needs an
older fgl. Easily ammended. The second issue is that it relies on a
broken FunctionalDependencies behaviour which was fixed with 7.8.3 which
means it's non-trivial to patch. I suspect no one with 7.8.3 has had it
running.

I propose we simply remove it. I think in theory one should be able to compile it with something like 7.4.2 but 7.4.2 will have a very tough time trying to compile the modern versions of UHC's dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3563
base-commit: a2cc5f7cbb03aea9b3c59d5c631692bed6dfe629
