From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Changing versions of libraries shipped with GHC is hard
Date: Mon, 24 Nov 2014 00:33:19 +0000
Message-ID: <5099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5099
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Hit Enter before finishing this, sorry for this being empty at first)
As of now, we have all libraries which is bundled with GHC set as `null` to use GHC's version. This makes very hard for one, for example, to change `transformers` version to 0.4+ for a particular package he's working on. Of course he has to patch a copy of `nixpkgs` and recompile every Haskell package, praying that nothing would break with an update, but as of now he can't just set `transformers` to a new version, because other packages like `mtl` use `transformers` and are set to `null` too, which effectively prevents them from being built for a new version.

That's a problem with no clear solution. One approach would be to build all such libraries -- that's what `cabal sandbox` does AFAIU, and this should cause no problems apart from duplication for one GHC version. We, however, have several GHC versions, and some libraries may not work for older ones. This can be mitigated with overrides in `haskell-defaults.nix`, but it is far from ideal.

@peti ?
# enchancement #haskell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5099
