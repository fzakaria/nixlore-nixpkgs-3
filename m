From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to mapping buildInputs nix package to cabal extra-libraries
Date: Wed, 01 May 2019 05:15:43 +0000
Message-ID: <59948.c488212546@nixpkgs.nixlore.dev>
In-Reply-To: <59948@nixpkgs.nixlore.dev>
References: <59948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59948#issuecomment-488212546
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cabal new-configure resolve it
```
nix-shell --run "cabal new-configure --extra-lib-dirs=$(nix-build '<nixpkgs>' -A odpic)/lib"
```
