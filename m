From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: add doHpack (defaults to false)
Date: Sat, 06 Oct 2018 10:37:57 +0000
Message-ID: <40557.c427563739@nixpkgs.nixlore.dev>
In-Reply-To: <40557@nixpkgs.nixlore.dev>
References: <40557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40557#issuecomment-427563739
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to add how this is biting me, in slight hope that it changes our minds.

1. I'm using stack2nix which generates `src = ./cachix/cachix-api;`
2. I'm using stack for development, which when switching git branches, results into different cabal files
3. When using generated Nix expressions, Nix bails out with `cachix-api.cabal was modified manually, please use --force to overwrite.`
