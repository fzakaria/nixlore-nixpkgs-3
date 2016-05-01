From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpulseaudio-8.0-dev is added to LD_LIBRARY_PATH of Firefox
Date: Sun, 01 May 2016 00:36:31 +0000
Message-ID: <15126.c216005174@nixpkgs.nixlore.dev>
In-Reply-To: <15126@nixpkgs.nixlore.dev>
References: <15126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15126#issuecomment-216005174
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick workaround might be using:

``` nix
# temporary solution for https://github.com/NixOS/nixpkgs/issues/15126
((wrapFirefox.override { libpulseaudio = libpulseaudio.out; }) firefox-unwrapped { })
```

… instead of `firefoxWrapper` directly.
