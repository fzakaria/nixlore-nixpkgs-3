From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy-mkl: undefined symbol: omp_get_num_procs
Date: Tue, 23 Oct 2018 22:30:00 +0000
Message-ID: <48876.c432445176@nixpkgs.nixlore.dev>
In-Reply-To: <48876@nixpkgs.nixlore.dev>
References: <48876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48876#issuecomment-432445176
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked PR fixes your issue by wrapping `mkl`, and it gets us very close to passing all of the test cases in `numpy` as well.  I think `mkl` is the right place to fix this, since other packages that depend on it but don't depend on `numpy` will also need this lib entry.
