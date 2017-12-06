From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.tmp-postgres: Add pginit dependency
Date: Wed, 06 Dec 2017 04:43:20 +0000
Message-ID: <32324.c349531790@nixpkgs.nixlore.dev>
In-Reply-To: <32324@nixpkgs.nixlore.dev>
References: <32324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32324#issuecomment-349531790
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Do you know some way I can propagate the `pginit` program (necessary for this library to function) onto the PATH of a nix-shell? Basically, it would be nicer for users if the following program were to work without adding `-p postgresql` to the command line:

```
#! /usr/bin/env nix-shell
#! nix-shell -i runghc --pure -p "pkgs.haskellPackages.ghcWithPackages (h: [h.tmp-postgres])"
import Database.Postgres.Temp
import Control.Exception
main = startAndLogToTmp [] >>= either throwIO (putStrLn . connectionString)
```
