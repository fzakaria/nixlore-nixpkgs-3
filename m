From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current ghc-8.8.3 has been corrupted in Hydra cache
Date: Wed, 01 Apr 2020 13:53:40 +0000
Message-ID: <83971.c607263615@nixpkgs.nixlore.dev>
In-Reply-To: <83971@nixpkgs.nixlore.dev>
References: <83971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83971#issuecomment-607263615
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've asked people in #nixos-dev to check this too with this script:

```sh

#!/bin/sh

set -x

nix-store -r /nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3; echo $?

nix-store --verify-path  /nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3; echo $?

nix hash-path /nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3; echo $?
```

and have gotten `sha256-X1cmrtxXmar4P1L+Om7edBeo3I8lEx9dyX2Ti4Z6LQY=` from:

Germany (3x)
CZ
North Carolina, USA
London, UK
Sweden
France (2x)
Portland, USA
Germany / Bavaria / Landkreis Ebersberg Gemeinde Poing (near Markt Schwaben)
Paris (2x)
Frankfurt
London
OVH, Strasbourg
GCP, us-west-2
Oregon, US
