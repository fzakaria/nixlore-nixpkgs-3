From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #7272 - Allow users to override importsArgs in eval-config.nix.
Date: Sun, 02 Aug 2015 16:45:38 +0000
Message-ID: <8932.c127042893@nixpkgs.nixlore.dev>
In-Reply-To: <8932@nixpkgs.nixlore.dev>
References: <8932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8932#issuecomment-127042893
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I understand how the `release.nix` file would look like (the file evaluated by Hydra which overrides the default values), but how would the individual `config-*.nix` files declare and use arguments with default values? 

The point of having the default values was so that I could directly evaluate (e.g.) `config-wizylap.nix` locally using `nixos-rebuild switch` or `nixops deploy`without having to manually specify those values.
