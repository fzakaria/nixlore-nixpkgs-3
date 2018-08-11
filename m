From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 11 Aug 2018 19:13:21 +0000
Message-ID: <42807.c412295876@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-412295876
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does @ttuegel know something about the atlas failure? It also does not build on Hydra since some days ago:

I am looking at the ATLAS failure, but is it possible to use OpenBLAS for this package instead? For legacy compatibility we have `openblasCompat`, but any recent package _should_ be able to use `openblas`. We keep ATLAS around for historical reasons only; it hasn't been maintained upstream in years. OpenBLAS is a superior implementation in every way.
