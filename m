From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: use makeExtensible
Date: Sat, 25 Feb 2017 22:48:52 +0000
Message-ID: <23192.c282518322@nixpkgs.nixlore.dev>
In-Reply-To: <23192@nixpkgs.nixlore.dev>
References: <23192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23192#issuecomment-282518322
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple (yet somewhat contrived) demonstration of use:
```nix
let pkgs = import <nixpkgs> {};

in

(pkgs.haskell.packages.ghc802.extend (self: super: {
  conduit-extra = pkgs.haskell.lib.overrideCabal super.conduit-extra (drv: {
    src = "${pkgs.fetchFromGitHub {
      owner = "luigy";
      repo = "conduit";
      rev = "aeb20e4eb7f7bfc07ec401c82821cbb04018b571";
      sha256 = "10kz2m2yxyhk46xdglj7wdn5ba2swqzhyznxasj0jvnjcnv3jriw";
    }}/conduit-extra";
  });
})).conduit-extra
```
This will help clean up some of [`reflex-platform`](https://github.com/reflex-frp/reflex-platform/blob/develop/default.nix).
