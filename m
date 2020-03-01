From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: 3.0.14 -> 3.3.9 & fix build
Date: Sun, 01 Mar 2020 18:51:11 +0000
Message-ID: <81443.c593130977@nixpkgs.nixlore.dev>
In-Reply-To: <81443@nixpkgs.nixlore.dev>
References: <81443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81443#issuecomment-593130977
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good, alltho I'm not sure if it's really worth maintaining impure packages in nixpkgs.

@LnL7 Yeah I agree. I first tried to build it using the `xcbuildHook` with `xcbuild` but it always failed because it couldn't find the headers of `apr-1/base64.h`. I tried to include them using `export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${pkgs.aprutil.dev}/include/apr-1` and some other combinations of using `NIX_CFLAGS_COMPILE` but it didn't work and I gave up trying to build it purely.

As it is a pretty popular app on MacOS I still fixed it while at it.
