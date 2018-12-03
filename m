From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mythes: doesn't build on master
Date: Mon, 03 Dec 2018 23:02:09 +0000
Message-ID: <51297.c443903950@nixpkgs.nixlore.dev>
In-Reply-To: <51297@nixpkgs.nixlore.dev>
References: <51297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51297#issuecomment-443903950
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is coming from linking an executable called `example`, so I'm guessing this is just part of the test suite, and `ncurses` isn't actually a dependency of the built derivation. In fact, when I add `ncurses` to `nativeBuildInputs` I still get:

```
$ nix-store -q --references /nix/store/dh12k1y0067diql9wc7d7cc4c07i82mn-mythes-1.2.4
/nix/store/mrfcv8ipiksfdrx3xq7dvcrzgg2jdfsw-glibc-2.27
/nix/store/isirn78igzhrpi0rsvjml26rm1hsbwqp-perl-5.28.0
/nix/store/x3jacyl2lp46wcd6n9qyn07rhafnsp1q-gcc-7.3.0-lib
/nix/store/dh12k1y0067diql9wc7d7cc4c07i82mn-mythes-1.2.4
```
