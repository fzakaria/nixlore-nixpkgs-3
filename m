From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do you work around broken haskell packages?
Date: Sun, 13 Sep 2020 13:29:52 +0000
Message-ID: <83383.c691671678@nixpkgs.nixlore.dev>
In-Reply-To: <83383@nixpkgs.nixlore.dev>
References: <83383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83383#issuecomment-691671678
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: here's something I use that is a little more dense, but the point is that you can have a `hpkgs.nix` file where you define your updated `haskellPackages`, then you use that whenever you need to use `haskellPackages`:

```nix
# hpkgs.nix

{ compiler ? "ghc884"
, pkgs
}:

let
  inherit (pkgs.lib.trivial) flip pipe;
  inherit (pkgs.haskell.lib) appendPatch appendConfigureFlags;

  hakyllFlags = [ "-f" "watchServer" "-f" "previewServer" ];

  haskellPackages = pkgs.haskell.packages.${compiler}.override {
    overrides = hpNew: hpOld: {
      hakyll =
        pipe
           hpOld.hakyll
           [ (flip appendPatch ./hakyll.patch)
             (flip appendConfigureFlags hakyllFlags)
           ];

      # ...
    };
  };
in haskellPackages
```
