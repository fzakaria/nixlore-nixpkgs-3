From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchzip and friends: Set "name" to "source" by default"
Date: Tue, 31 Oct 2017 11:02:22 +0000
Message-ID: <31004.c340729249@nixpkgs.nixlore.dev>
In-Reply-To: <31004@nixpkgs.nixlore.dev>
References: <31004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31004#issuecomment-340729249
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Indeed. The rebuild failed with hash mismatch, I knew that the hash in the nix store depends on derivation name, but I did not consider that it may be computed from the specified `sha256` value rather than actual contents.

@edolstra 

> Do you have an example of a particular package that fails to build?

The `0636abs…` mismatch is from [`luaPackages.luastdlib.src`](https://github.com/NixOS/nixpkgs/blob/fe9cefa7e4ed4da1a0d1d9777bf0f7145fff22e3/pkgs/top-level/lua-packages.nix#L446). Apparently `release.zip` is a link to the latest GitHub release. I've fixed it in #31031.

---

Still, the motivation for https://github.com/NixOS/nixpkgs/commit/c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f is not clear to me. How is that useful? Readable names in nix store are definitely desirable (e.g. https://github.com/NixOS/nixpkgs/commit/a8603605aaaf780aa45edd0f16c8c9588455ccf2) — I would not like to turn `/nix/store/hash-name/` into `/nix/store/hash/` neither for all derivations nor just for sources.
