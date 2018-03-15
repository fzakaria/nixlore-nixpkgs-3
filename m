From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "With-packages" wrapper for GHC does not wrap Haddock
Date: Thu, 15 Mar 2018 06:46:45 +0000
Message-ID: <36976.c373277522@nixpkgs.nixlore.dev>
In-Reply-To: <36976@nixpkgs.nixlore.dev>
References: <36976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36976#issuecomment-373277522
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conceptually, I think it's something like this...
```
export gwh=$(nix-build --no-out-link -E 'with import <nixpkgs> {}; haskellPackages.ghcWithHoogle (hps: with hps; [ binary binary-orphans  ])')

$gwh/bin/haddock -B $gwh/lib/ghc-* --optghc -package --optghc binary-orphans
echo $?
```
and the haddock wrapper in $gwh could just have that -B as its default.
