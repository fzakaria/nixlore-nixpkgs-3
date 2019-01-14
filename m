From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: findutils locate is installed by default
Date: Mon, 14 Jan 2019 08:21:30 +0000
Message-ID: <53925.c453927723@nixpkgs.nixlore.dev>
In-Reply-To: <53925@nixpkgs.nixlore.dev>
References: <53925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53925#issuecomment-453927723
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can tell nixpkgs (resp. `nix-env`) to prefer the binaries of one package over another's by altering the package's priority.  Simply put the following snippet either in your `~/.config/nixpkgs/config.nix` or beneath `nixpkgs.config` in NixOS's `configuration.nix`:

    […]
    packageOverrides = pkgs: {
      mlocate = pkgs.lib.hiPrio pkgs.mlocate;
    };
    […]
