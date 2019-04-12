From: "garry-cairns" <garry-cairns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.brittany fails to build
Date: Fri, 12 Apr 2019 10:52:23 +0000
Message-ID: <54534.c482530735@nixpkgs.nixlore.dev>
In-Reply-To: <54534@nixpkgs.nixlore.dev>
References: <54534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54534#issuecomment-482530735
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also affected by this upon trying to upgrade to 19.03. @dkellner you mentioned fixing the boundaries upstream. Am I understanding correctly that you mean version bounds in brittany's cabal file? I'm game for trying to help but my enthusiasm outweighs my expertise here.

Another workaround for those caught upgrading is as follows:

    { config, pkgs, ... }:
    
    let
      oldTarball = fetchTarball https://nixos.org/channels/nixos-18.09/nixexprs.tar.xz;
    in
    
    {
      # Setup nixpkgs
      nixpkgs.config = {
        allowUnfree = true;
        firefox = {
          enableGnomeExtensions = true;
        };
        packageOverrides = pkgs: {
          old = import oldTarball {
            config = config.nixpkgs.config;
          };
        };
      };
    
      # List packages installed in system profile. To search by name, run:
      # $ nix-env -qaP | grep wget
      environment.systemPackages = with pkgs; [
        cabal2nix
        chrome-gnome-shell
        chromium
        firefox
        fish
        ghostscript
        gimp
        git
        gnupg
        inkscape
        keepass
        krita
        mimeo
        msmtp
        nixops
        nix-prefetch-git
        notmuch
        offlineimap
        pass
        python37Full
        scribusUnstable
        stockfish
        unzip
        zeal
    
        # Haskell packages
        cabal-install
        ghc
        old.haskellPackages.brittany
        haskellPackages.hakyll
        hlint
      ];
    }
