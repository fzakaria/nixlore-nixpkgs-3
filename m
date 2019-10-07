From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sequoia fails at checkPhase
Date: Mon, 07 Oct 2019 18:18:34 +0000
Message-ID: <70646.c539139980@nixpkgs.nixlore.dev>
In-Reply-To: <70646@nixpkgs.nixlore.dev>
References: <70646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70646#issuecomment-539139980
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [this](https://github.com/tikv/tikv/issues/4616) and [this](https://github.com/mit-pdos/noria/issues/125) bug reports, this seems like a ulimit issue. An interesting workaround for hydra could be using `RUST_TEST_THREADS=1`, as suggested in [this comment](https://github.com/mit-pdos/noria/issues/125#issuecomment-489805988) but it's certainly isn't necessary on my machine because I've tested the build and it passed it.
