From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsl: 1.16 -> 2.1
Date: Fri, 04 Dec 2015 20:40:12 +0000
Message-ID: <11113.c162076044@nixpkgs.nixlore.dev>
In-Reply-To: <11113@nixpkgs.nixlore.dev>
References: <11113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11113#issuecomment-162076044
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that `asymptote-2.35` is incompatible with `gsl-2` (similar API change problem as for `orpie`).

Also, `Kst` fails to build with `gsl-2`:

```
src/plugins/fits/exponential_unweighted/../non_linear.h:180:40: error: 'struct gsl_multifit_fdfsolver' has no member named 'J'
           gsl_multifit_covar( pSolver->J, 0.0, pMatrixCovariance );
                                        ^
```
