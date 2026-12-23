From: "Filippo-Galli" <Filippo-Galli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyro-ppl: 1.9.2 -> 1.9.3
Date: Wed, 23 Dec 2026 11:02:36 +0000
Message-ID: <605950.r6477982101@nixpkgs.nixlore.dev>
In-Reply-To: <605950@nixpkgs.nixlore.dev>
References: <605950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605950#pullrequestreview-6477982101
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

`pyro-ppl` 1.9.3 and all of its direct dependents (`funsor`, `flyingsquid`, `pgmpy`) built cleanly for both Python 3.13 and 3.14.              

The 8 `python313Packages` failures in the `nixpkgs-review` report are just a cascade from a transient failure in `python313Packages.numpyro`   
(which is green on Hydra). `pyro-ppl` is only in `funsor`'s `nativeCheckInputs` and is not in `numpyro`'s build or test closure, so this       
failure is unrelated to the `pyro-ppl` update.

Reviewed-by: Filippo-Galli <Filippo-Galli@users.noreply.github.com>
