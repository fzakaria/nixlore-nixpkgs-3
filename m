From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPU hogged by "gvfsd-trash" when using MATE desktop manager
Date: Sat, 21 Mar 2020 04:08:34 +0000
Message-ID: <83023.c601991165@nixpkgs.nixlore.dev>
In-Reply-To: <83023@nixpkgs.nixlore.dev>
References: <83023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83023#issuecomment-601991165
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the `configuration.nix` above, what I have found is if you make new user account and log in with it, the problem disappears!

`configuration.nix` that I mentioned above is made for test usage. But, the problem first appeared with much more complex `configuration.nix` file where xmonad is enabled and whatnot. There, I solved the problem by making my custom `xmonadBin` (from [https://github.com/NixOS/nixpkgs/blob/04a71194a807be421a41f308ba77529fd5dd1df0/nixos/modules/services/x11/window-managers/xmonad.nix#L13](url)) and put that directly into MATE like below.
```
{ config, pkgs, ... }:

let

  inherit (pkgs.lib) mkOption mkIf optionals literalExample;
  cfg = config.services.xserver.windowManager.xmonad;
  xmonadBin = pkgs.writers.writeHaskell "xmonad" {
    ghc = cfg.haskellPackages.ghc;
    libraries = [ cfg.haskellPackages.xmonad ] ++
                cfg.extraPackages cfg.haskellPackages ++
                (with cfg.haskellPackages; [ xmonad-contrib xmonad-extras ]);
  } ``
--- put my xmonad.hs config here ---
    ``;
in
{
...
 services = {
    xserver = { 
      enable = true;
      displayManager.defaultSession = "mate";
      desktopManager = {
        mate.enable = true;
      };

      displayManager.sessionCommands = ''
        export CUSTOMXMONAD=${xmonadBin}
        ${xmonadBin} --replace &
      '';
    };
... 
}
```
Then logging into `mate` session (usually without the above trick, there is also `mate+xmonad` and `none+xmonad` sessions), the problem disappears. But without the above trick, if you log in with `mate+xmonad` session, the problem is still there.
