From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 01:08:23 +0000
Message-ID: <43017.c402579286@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#issuecomment-402579286
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm generally *super duper* happy about these changes, except for the `pkgs/top-level/haskell-packages.nix` ones. The idea with there is that instead of doing `buildCompiler` everywhere, we can just do `buildHaskellPackages.compiler`, `buildHaskellPackages.hscolour`, etc. This is just like how we do `buildPackages.stdenv.cc` instead of a hypothetical `stdenv.buildCC` or something. `bootPkgs` i think also should be kept, and instead the ghcs should do `bootPkgs.hscolour` instead of taking a seprate `hscolour` argument.
