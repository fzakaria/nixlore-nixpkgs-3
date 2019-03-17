From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Sun, 17 Mar 2019 00:24:49 +0000
Message-ID: <36200.c473603955@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-473603955
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@albertov: yes it does support TH if you can construct a runner. Our windows cross compilation infrastructure uses wine for this. `grep` for withTH in input-output-hk/iohk-nix.

As a usage example check out input-output-hk/cardano-chain (hint, also check the relevant builds on our hydra instance to see the jobs we define).

@nomeata using `cross-ncg` uses the native code gen instead of the llvm one for cross compilation. This is only available when targeting x86_64.

There are sadly quite a few patches involved. The intention is to upstream them all though.

The library issue with windows in nix is mildly annoying. As a general hack you can either try to build as much statically as possible, or collect all .dlls from the dependency closure and copy them over into $out/bin.

As a general note: I have absolutely no idea how well the haskell packages in nix are suited for windows cross compilation. They are I believe generated with cabal2nix and as such do not contain any conditionals from the cabal files. They are flattened at generation time and most likely to os=linux and some predefined flags :-(
