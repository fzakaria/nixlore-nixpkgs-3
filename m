From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Fri, 09 Oct 2015 02:07:17 +0000
Message-ID: <10215.c146737062@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-146737062
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I've tested declaring the built-in packages that way, but it doesn't seem to work:

```
# configuration-ghcjs.nix
aeson = if self.ghc.isGhcjs then null else overrideCabal super.aeson (drv: {
  version = "0.9.0.1";
  sha256 = "1g7qdq7zpyvqwmh4sfhizqpb51cg24lrcj9vq5msz8k896y7vfcj";
})
```

When trying to use this version of `aeson` with the GHC side of my project (eg. `buildTools = [ haskell.packages.ghcjs.aeson ];`) it still receives `null`, not the derivation. I think this is because `self.ghc` is actually defined when the package set is defined, not when the package gets passed to a compiler ([pkgs/top-level/haskell-packages.nix#L107](https://github.com/NixOS/nixpkgs/blob/b2588adb6eb20dfab266e8804123b5f8b6b1128d/pkgs/top-level/haskell-packages.nix#L107)). This would make the conditional always return the same result.
