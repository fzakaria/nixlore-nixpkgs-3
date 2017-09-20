From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Provide a way for full `set -x` debugging
Date: Wed, 20 Sep 2017 00:09:34 +0000
Message-ID: <29580.c330708137@nixpkgs.nixlore.dev>
In-Reply-To: <29580@nixpkgs.nixlore.dev>
References: <29580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29580#issuecomment-330708137
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want a less intrusive alternative, you could treat `NIX_DEBUG` as a string of one letter flags, using `NIX_DEBUG=x` and `[[ "${NIX_DEBUG:-}" == *x* ]]` to activate `set -x`. This will not require changing anything beyond `stdenv/generic/setup.sh`.

---

As a sidenote, I wrote a Linux tool that proved very useful to debug and inspect all kinds of build problems called [fptrace](https://github.com/orivej/fptrace). It supervises a build process and writes a shell script for each program launched during the build. You can examine what environment variables were set, what command line arguments were passed, and repeat any build step, possibly altering it beforehand. The command will look like `fptrace -e -rm -s /tmp/fp nix-build -K …`.

You may be aware of this, but @dezgeg wrote the great [nix-debug-shell](https://github.com/dezgeg/nix-debug-shell) that surpassed my need for `set -x` in the stdenv.
