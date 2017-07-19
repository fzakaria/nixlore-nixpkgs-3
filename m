From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: init at 0.0.9 (and patch armadillo's buildInputs)
Date: Wed, 19 Jul 2017 21:44:35 +0000
Message-ID: <27505.c316527154@nixpkgs.nixlore.dev>
In-Reply-To: <27505@nixpkgs.nixlore.dev>
References: <27505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27505#issuecomment-316527154
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Afaik openblas should include all lapack routines, so I think we should check why armadillo depends on an extra library for that.

Huh. All I know so far is that the armadillo build reports "LAPACK_FOUND = NO" (for instance in <http://hydra.nixos.org/build/56592131/log>), and that adding `liblapack` to its `buildInputs` is all that's necessary to make it not die with error messages like "`svd(): use of LAPACK must be enabled`", which are reported using `arma_stop_logic_error`.

Any suggestions on how to investigate this?

(Also, I botched my `fetchurl` call, so I've pushed a revised version that should actually build this time...)
