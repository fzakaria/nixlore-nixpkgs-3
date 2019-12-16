From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Numpy-1.17.{2-4} segfaults tests when built with openblas
Date: Mon, 16 Dec 2019 09:57:06 +0000
Message-ID: <75718.c565988395@nixpkgs.nixlore.dev>
In-Reply-To: <75718@nixpkgs.nixlore.dev>
References: <75718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75718#issuecomment-565988395
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard `numpy` in nixpkgs is already build against openblas. However, it is built against `openblasCompat`, which uses the 32 bit integer interface. `openblas` uses the 64 bit integer interface. This is common problem with Fortran libraries. Both, the program linking the library and the library itself, must be built with the same convention (see [ILP64 vs LP64](https://en.wikipedia.org/wiki/64-bit_computing#64-bit_data_models))
