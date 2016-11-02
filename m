From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Wed, 02 Nov 2016 22:55:16 +0000
Message-ID: <15043.c258024327@nixpkgs.nixlore.dev>
In-Reply-To: <15043@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#issuecomment-258024327
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normal packages do have their hashes preserved, but I'm getting missing `isFreeBSD` flags for some reason on `xburstutils`, one of the few (the only?) users of cross toolchains in normal uncross nixpkgs. 

---

@copumpkin the last commit is my attempt to make debugging stdenvs with this new system easier, but I'm worried it just over-complicates. As someone who's definitely put blood sweat and tears into debugging that :), what do you think?

The basic issue is that now the flow data is `./default.nix` -> `./pkgs/top-level/default.nix` -> `./pkgs/stdenv/default.nix`, and the first two infer parameters parameters for downstream including a partially-applied `allPackages` for the stdenvs. `nix-repl ./pkgs/stdenv/default.nix` thus will give you stdenvs called with different parameters, which is a nuisances.
