From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run check phase by default
Date: Mon, 10 Dec 2018 15:48:19 +0000
Message-ID: <33599.c445863108@nixpkgs.nixlore.dev>
In-Reply-To: <33599@nixpkgs.nixlore.dev>
References: <33599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33599#issuecomment-445863108
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be missing something, but I added `config.doCheckByDefault = true;` to my `/etc/nixos/configuration.nix` and `nix-build -A haskell.compiler.ghc863` doesn't rebuild and test but pulls a binary from the cache. If I add `doCheck = true;` to the derivation then it does a build and test. Is this expected?
