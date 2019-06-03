From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Mon, 03 Jun 2019 09:17:17 +0000
Message-ID: <57947.c498179220@nixpkgs.nixlore.dev>
In-Reply-To: <57947@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#issuecomment-498179220
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> The libmkl_cdft_core.dylib isn't in the derivation for Linux. Is it intended @bhipple? Should we also drop it for Darwin?
>
> I'm not sure; I don't have access to a Darwin machine to test. But if you don't need it then certainly we should drop it; this package is huge, which is why we have the fixed output derivation to avoid rebuilds whenever possible.

You don't need it if you only use the MKL as a BLAS/LAPACK provider. But shouldn't we include all libraries for users that need other MKL functionalities?
