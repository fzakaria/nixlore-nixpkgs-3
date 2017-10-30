From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad-with-packages: ld problem and can not rebuild xmonad.
Date: Mon, 30 Oct 2017 12:18:53 +0000
Message-ID: <30949.c340427604@nixpkgs.nixlore.dev>
In-Reply-To: <30949@nixpkgs.nixlore.dev>
References: <30949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30949#issuecomment-340427604
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: use this option in `configuration.nix`

    services.xserver.windowManager.xmonad.haskellPackages = pkgs.haskell.packages.ghc821;

Current `haskellPackages` seem to build around `ghc 8.0.2`.

Might related to this [arch bug](https://bugs.archlinux.org/task/54561)
