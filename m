From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Pass `dontStrip` to cabal. Fixes #43506
Date: Sat, 14 Jul 2018 01:45:00 +0000
Message-ID: <43508.c404990097@nixpkgs.nixlore.dev>
In-Reply-To: <43508@nixpkgs.nixlore.dev>
References: <43508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43508#issuecomment-404990097
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this using

`NIX_PATH=nixpkgs=. nix-build --expr 'with import <nixpkgs> {}; haskell.lib.overrideCabal haskellPackages.hello (old: { dontStrip = true; postInstall = "${pkgs.file}/bin/file dist/build/hello/hello $out/bin/hello"; })'`
