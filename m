From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl missing dynamic-linking
Date: Sun, 28 Jun 2015 17:05:25 +0000
Message-ID: <8543.c116299210@nixpkgs.nixlore.dev>
In-Reply-To: <8543@nixpkgs.nixlore.dev>
References: <8543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8543#issuecomment-116299210
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @dnhgff. I'm still figuring it out. No matter what I do, I can't get get configureFlags or configurePhase to pass the interpolated value of `$out`. It just ends up literally configuring it as `./configure --prefix=$out`. I did have success using a builder script.

```
source $stdenv/setup

tar xvfz $src
cd musl*

./configure --prefix=$out --enable-static --enable-shared --syslibdir="$out"/lib
make -j16
make install
```

This clunky solution works, but I'm sure it's not how the pros do it.
