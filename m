From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Sat, 22 Jul 2017 14:50:23 +0000
Message-ID: <27344.c317188413@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#issuecomment-317188413
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started a build on NixOS (too), and ended up with this result:

```
...
99% tests passed, 1 tests failed out of 208

Total Test time (real) = 207.77 sec

The following tests FAILED:
        149 - qa_constellation_receiver (Failed)
Errors while running CTest
make: *** [Makefile:152: test] Error 8
builder for ‘/nix/store/6kkc2n98g942m1zapcl5693sdlgh5y95-gnuradio-3.7.11.drv’ failed with exit code 2
error: build of ‘/nix/store/6kkc2n98g942m1zapcl5693sdlgh5y95-gnuradio-3.7.11.drv’ failed
The invocation of "nix-build -A gnuradio-osmosdr -A gnuradio-with-packages -A inspectrum -A qwt6_qt4 -A gqrx -A gnuradio-rds -A gplates -A gnuradio-gsm -A gnuradio-nacl -A gnuradio -A libosmocore -A gnuradio-ais /home/bfo/proj/code/forks/nixpkgs-master" failed
```
