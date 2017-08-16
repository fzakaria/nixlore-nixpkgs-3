From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: purescript fails to install because of missing dependencies on nixos-unstable
Date: Wed, 16 Aug 2017 02:30:45 +0000
Message-ID: <28296.c322647654@nixpkgs.nixlore.dev>
In-Reply-To: <28296@nixpkgs.nixlore.dev>
References: <28296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28296#issuecomment-322647654
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

purescript's dependencies need to be bumped and a new version released.

in the meantime you can override the purescript package like so in your config.nix:

```nix
{
  packageOverrides = super: let self = super.pkgs; in with self; rec {

    purescript = super.haskell.lib.overrideCabal super.haskellPackages.purescript (oldAttrs: {
      src = fetchgit {
        url = "https://github.com/mjhoy/purescript.git";
        rev = "34d6a278e28eb131915b57a18dda44e033619dd5";
        sha256 = "0wrm6h0idh4q0yx92i2vzagcf8zzbx34xisx4s9la0sdy4by4s7r";
      };
      buildDepends = [ haskellPackages.hpack ];
      postPatch = ''hpack'';
    });
   
    # ....
}
```

this fetches https://github.com/mjhoy/purescript/commit/34d6a278e28eb131915b57a18dda44e033619dd5 which bumps the glob dependency (blaze-html was fixed in https://github.com/purescript/purescript/pull/3031)

i've opened a PR with purescript on the glob dependency. https://github.com/purescript/purescript/pull/3041
