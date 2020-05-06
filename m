From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxnet: use openblas, fix build
Date: Wed, 06 May 2020 18:04:22 +0000
Message-ID: <87118.r406859219@nixpkgs.nixlore.dev>
In-Reply-To: <87118@nixpkgs.nixlore.dev>
References: <87118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87118#pullrequestreview-406859219
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should keep using the virtual package, so that if someone overlays `mkl` as the `blas` implementation `mxnet` will pick it up correctly.  

Sometimes, we need the specific provider package in buildInputs as well, to get things like cmake hooks or path searches working.  The way to do that is to also add `blas.provider` to the `buildInputs`, which will cleanly and consistently handle the choice.

CC @matthewbauer I'm pretty sure the above is correct; I had to do something similar for `pytorch`.  Perhaps we should add to the manual?
