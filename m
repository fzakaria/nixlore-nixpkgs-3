From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GNU threading and Fortran libraries to MKL package
Date: Fri, 13 Dec 2019 23:36:58 +0000
Message-ID: <75526.c565650072@nixpkgs.nixlore.dev>
In-Reply-To: <75526@nixpkgs.nixlore.dev>
References: <75526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75526#issuecomment-565650072
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not package the static libraries by default. Could we make them optional (e.g. enableStatic)?

@bhipple It would make sense at some point in the future to split the components MKL into separate derivations (for example mkl-base, mkl-scalapack, mkl-fftw, etc.) to make it smaller. One rarely needs all of the components at once.
