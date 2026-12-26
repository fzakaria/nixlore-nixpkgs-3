From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] treewide: use meta.{cmake,pkg}ConfigModules where possible
Date: Sat, 26 Dec 2026 17:02:24 +0000
Message-ID: <607221.c8098471173@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221#issuecomment-8098471173
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two ways to tell the `hasCmakeConfigModules` / `hasPkgConfigModules` testers which config modules ought to be present: one is to specify `moduleNames` as an argument to the tester, but it defaults to looking at `meta.cmakeConfigModules` / `meta.pkgConfigModules`. One can look up `passthru.tests.<test-name>.moduleNames` but in principle `<test-name>` can be anything (although I did standardize to `pkg-config` / `cmake-config` here, as it is in most of nixpkgs) so it's harder to look up.

There is also the `testMetaPkgConfig` tester, which does not allow for the `moduleNames` argument at all and always looks at `meta.pkgConfigModules`.

So if these config lists are migrated to `meta` it's easier to access them consistently.

In principle one can also specify the `meta` attributes without supplying a tester (although that seems like bad practice).

In a future where all these config module list are properly populated throughout nixpkgs I suppose more builders can do clever things for lookups, but for now it's only Haskell that actually uses `meta.pkgConfigModules` (I don't know the details).
