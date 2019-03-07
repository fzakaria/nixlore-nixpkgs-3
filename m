From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Thu, 07 Mar 2019 14:07:42 +0000
Message-ID: <56860.c470538576@nixpkgs.nixlore.dev>
In-Reply-To: <56860@nixpkgs.nixlore.dev>
References: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860#issuecomment-470538576
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @matthewbauer, this command works indeed:
```
nix-shell --run "cabal new-repl --extra-lib-dirs=$(nix-build '<nixpkgs>' -A z3.lib)/lib"
```
How would one properly expose the required directories in nix-shell?
