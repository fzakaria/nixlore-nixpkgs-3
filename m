From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Fri, 22 Jan 2021 18:18:12 +0000
Message-ID: <85636.c765598732@nixpkgs.nixlore.dev>
In-Reply-To: <85636@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#issuecomment-765598732
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, looks good. I really wish #104026 is fixed somehow. R from nixpkgs is the only R I know that works incorrectly with MKL. I am thinking to create my own derivation for R which uses MKL directly.

might also be nice to just change the R packaging so that it can work with the blas/lapack providers more nicely. Looking at https://stackoverflow.com/questions/14996697/compile-r-with-mkl-with-mulithreads-support , may expose some passthru linking options, and just have R consume those additional configure flags conditionally
