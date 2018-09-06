From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.tensorflow-mnist-input-data: fetch
Date: Thu, 06 Sep 2018 06:30:48 +0000
Message-ID: <46103.c418980239@nixpkgs.nixlore.dev>
In-Reply-To: <46103@nixpkgs.nixlore.dev>
References: <46103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46103#issuecomment-418980239
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading [the source](https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal.hs#L113
) I understand that packages are marked `broken` when they have missing dependencies.  The `tensorflow-mnist-input-data` dependency of `tensorflow-mnist` is probably considered missing since it's not published on Hackage.

The best solution is to have an override for `tensorflow-mnist` where we get rid of the `broken = true` flag and point `tensorflow-mnist-input-data` to the actual package.

We should also report an issue at https://github.com/tensorflow/haskell/issues to publish `tensorflow-mnist-input-data` to Hackage.
