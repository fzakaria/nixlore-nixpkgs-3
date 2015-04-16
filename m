From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell doesn't build on current nixpkgs
Date: Thu, 16 Apr 2015 09:55:42 +0000
Message-ID: <7386.c93696355@nixpkgs.nixlore.dev>
In-Reply-To: <7386@nixpkgs.nixlore.dev>
References: <7386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7386#issuecomment-93696355
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general idea is that you use something like `ihaskell.packages = self : with self; [ wreq ];` in your `~/.nixpkgs/config.nix`, or `nixpkgs.config.ihaskell.packages = self: with self; [ wreq ];` in `configuration.nix` to override the global `ihaskell` systemPackage, in order to extend the ihaskell package set. Note that you cannot change from the default package set `haskellngPackages`, an alias to `haskell-ng.packages.ghc784`. If you want to use another package set like `haskell-ng.packages.ghc7101` you need to create your own environment wrapper, as you did, or run the nixos service. I was thinking about adding the possibility to override the package set for regular nixpkgs users but was distracted by something shiny. the nixos service configuration would look something like: `services.ihaskell = { enable = true; haskellPackages = pkgs.haskell-ng.ghc7101; extraPackages = self: with self; [ wreq ]}`

@karshan @utdemir thank you guys for the issue and PR! nixpkgs is like an unruly child which needs constant attention :)
