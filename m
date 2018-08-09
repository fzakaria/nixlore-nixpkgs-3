From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: add example on haskellPackages overlay
Date: Thu, 09 Aug 2018 12:25:38 +0000
Message-ID: <44718.c411739359@nixpkgs.nixlore.dev>
In-Reply-To: <44718@nixpkgs.nixlore.dev>
References: <44718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44718#issuecomment-411739359
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your example is fine, there is a missing brace but that is inessential. You might have expected that the attribute at ```haskellPackages.cabal-helper.jailbreak``` exists because of the definition of ```doJailbreak``` but if you follow the definition of ```overrideCabal```, you'll see that the ```jailbreak``` attribute ends up as an argument to the haskell builder defined in ```generic-builder.nix```, it is not materialized as an attribute in the final derivation. To see that your overlay works you could compare the derivation hashes of the new and the old ```cabal-helper``` or you could inspect ```haskellPackages.cabal-helper.postPatch```.

I would have written the example almost the same but composing with potential old overrides:
```nix
self: super: {
  haskellPackages = super.haskellPackages.override (oldArgs: {
    overrides =
      self.lib.composeExtensions (oldArgs.overrides or (_: _: {}))
        (hself: hsuper: {
          cabal-helper = self.haskell.lib.doJailbreak hsuper.cabal-helper;
        });
  });
}
```
