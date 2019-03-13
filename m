From: "NickSeagull" <NickSeagull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hakyll does not configure against pandoc-2.7
Date: Wed, 13 Mar 2019 18:42:03 +0000
Message-ID: <57479.c472554166@nixpkgs.nixlore.dev>
In-Reply-To: <57479@nixpkgs.nixlore.dev>
References: <57479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57479#issuecomment-472554166
X-GitHub-Login: NickSeagull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endgame a workaround that I did was to override the pandoc of the package set with the `2.6` one:

```nix
pkgs.haskell.packages.${compiler}.extend(self: super: {
  pandoc = pkgs.haskell.lib.dontCheck (self.callHackage "pandoc" "2.6" {});
})
```
