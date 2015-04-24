From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal derivations with `editedCabalFile` field are broken by new hackage metadata revisions
Date: Fri, 24 Apr 2015 05:27:41 +0000
Message-ID: <7532.c95805685@nixpkgs.nixlore.dev>
In-Reply-To: <7532@nixpkgs.nixlore.dev>
References: <7532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7532#issuecomment-95805685
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick glance at hackage2nix / cabal2nix source code and it seems it is pretty much ready
for this.

`fetchOrFromDB` would have to take into account the optional revision already present in `Source`
(`sourceRevision`) to generate the url.

`Derivation` returned by `cabal2nix` also already have the `revision` field.

Now, there would be `generatePackageSet`'s following snippet to adapt so that
it tries to find the latest revision and then always fetches it by revision:
```
descr = hackage Map.! name Map.! pkgversion
```
and then, update `Derivation.revision` with it.

And at the very end, ensure the `revision` field gets printed in:
```
return $ nest 2 $ hang (string attr <+> equals <+> text "callPackage") 2 (parens (pPrint drv)) <+> (braces overrides <> semi)
```
