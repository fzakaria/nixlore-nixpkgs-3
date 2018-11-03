From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell SDL2 package not building
Date: Sat, 03 Nov 2018 08:37:59 +0000
Message-ID: <46130.c435570904@nixpkgs.nixlore.dev>
In-Reply-To: <46130@nixpkgs.nixlore.dev>
References: <46130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46130#issuecomment-435570904
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskellPackages.sdl2` has a test-suite, which needs an x server or some such, which isn't available in the build environment. We should disable its tests. You can help yourself with the following nixpkgs configuration:
Put
```
{
  packageOverrides = pkgs: with pkgs; {
    haskellPackages = haskellPackages.override {
      overrides = self: super: {
        sdl2 = pkgs.haskell.lib.dontCheck super.sdl2;
      };
    };
  };
}
```
into `~/.config/nixpkgs/config.nix`
