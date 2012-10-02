From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixes the build error for 4.7 and 4.8 with both don't work with boost 1....
Date: Tue, 02 Oct 2012 15:00:49 +0000
Message-ID: <135.c9073922@nixpkgs.nixlore.dev>
In-Reply-To: <135@nixpkgs.nixlore.dev>
References: <135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135#issuecomment-9073922
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see this mail:
http://permalink.gmane.org/gmane.linux.distributions.nixos/9553

i use this in configuration.nix:
  nixpkgs.config.packageOverrides = pkgs : rec {
    kde4 = pkgs.kde48;
  };

  environment.systemPackages = with pkgs; [
    zsh
    linuxPackages.virtualbox
    kde4.kdemultimedia
    kde4.kdeaccessibility
    kde4.kdeadmin
    kde4.kdeartwork
    kde4.kdebindings
    kde4.kdeedu
    kde4.kdegames
    kde4.kdegraphics
    kde4.kdelibs
    kde4.kdemultimedia
    kde4.kdenetwork
    kde4.kdepim
    kde4.kdesdk
    kde4.kdetoys
    kde4.kdeutils
  ];
