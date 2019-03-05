From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Tue, 05 Mar 2019 14:47:04 +0000
Message-ID: <56860.c469706806@nixpkgs.nixlore.dev>
In-Reply-To: <56860@nixpkgs.nixlore.dev>
References: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860#issuecomment-469706806
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to pass ```--extra-lib-dirs``` and ```--extra-include-dirs``` into new-repl. So something like this:
```
$ nix-shell --run "cabal new-repl --extra-lib-dirs=$(nix-build "<nixpkgs> -A z3.lib)/lib"
```
But, we probably need to properly expose the extra-*-dirs in nix-shell.
