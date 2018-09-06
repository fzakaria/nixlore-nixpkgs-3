From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.tensorflow-mnist-input-data: fetch
Date: Thu, 06 Sep 2018 07:06:28 +0000
Message-ID: <46103.c418988135@nixpkgs.nixlore.dev>
In-Reply-To: <46103@nixpkgs.nixlore.dev>
References: <46103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46103#issuecomment-418988135
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now made these changes in this PR. I also reverted my `libtensorflow: 1.9 -> 1.10` upgrade since that broke the Haskell tensorflow packages and `libtensorflow` is only used by the Haskell packages so this revert doesn't break anything else.

I also removed the tensorflow packages from `dont-distribute-packages` so they will be build on Hydra again after the next `hackage2nix` run.

@GrahamcOfBorg build haskellPackages.tensorflow-mnist
