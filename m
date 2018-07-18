From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add recurseOnHydra function
Date: Wed, 18 Jul 2018 10:54:33 +0000
Message-ID: <43670.c405891754@nixpkgs.nixlore.dev>
In-Reply-To: <43670@nixpkgs.nixlore.dev>
References: <43670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43670#issuecomment-405891754
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this has broken evaluation, it seems to never terminate.
With this PR, running the following command with the file at https://github.com/NixOS/ofborg/blob/released/ofborg/src/outpaths.nix fails to ever finish evaluating, maybe check it out?

```
NIX_PATH=nixpkgs=. nix-env --query --available --no-name --attr-path --out-path --show-trace --option restrict-eval true --option build-timeout 3600 --argstr system x86_64-linux -f .gc-of-borg-outpaths.nix --arg checkMeta false
```
