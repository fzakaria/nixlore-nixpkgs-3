From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically generate LUA_PATH
Date: Wed, 04 Oct 2017 17:56:34 +0000
Message-ID: <29957.c334238624@nixpkgs.nixlore.dev>
In-Reply-To: <29957@nixpkgs.nixlore.dev>
References: <29957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29957#issuecomment-334238624
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto a perhaps clearer example is provided in https://github.com/NixOS/nixpkgs/blob/91f7042aa09eb7488267a01a68c46bab05d8515e/pkgs/development/libraries/aspell/aspell-with-dicts.nix

The expression you see is a function that is called with `callPackage`, as is commonly done in Nixpkgs.
Instead of returning a derivation, it returns an anonymous function that takes one argument, `f`, which when called returns a derivation. The `aspellDicts` is a dictionary of aspell dictionary derivations, e.g.
```
aspellDicts = {
  en = mkDerivation {...};
  nl = mkDerivation {...};
};
```
The argument `f` should then be an anonymous function that takes certain attributes from its own argument, e.g. `f = ps: [ ps.en ]`. If we then do `dicts = f aspellDicts`, the argument `aspellDicts` corresponds to `ps` and so we take the attribute `en` from `aspellDicts`.
