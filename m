From: "HaoZeke" <HaoZeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minuet: Fix build
Date: Sat, 05 Jan 2019 20:36:25 +0000
Message-ID: <53391.c451688457@nixpkgs.nixlore.dev>
In-Reply-To: <53391@nixpkgs.nixlore.dev>
References: <53391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53391#issuecomment-451688457
X-GitHub-Login: HaoZeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schmittlauch it doesn't, except that currently the automatic tests for this pr are failing because I added myself to maintainers.nix in the other PR. 

Fixing this build error is done in https://github.com/NixOS/nixpkgs/commit/5ab9f63c6c9e3435c57380107ba96ffa31c49420. 
The automated tests for this PR are failing because of https://github.com/NixOS/nixpkgs/commit/3f2e5f723e82b59b8f003201da7777ef3c631f0b. 

The check fails because:

```bash
undefined variable 'HaoZeke' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-0-gleber.ewr1.nix.ci/pkgs/applications/kde/minuet.nix:12:49
```

After the other PR is merged that would not be an undefined variable anymore.
