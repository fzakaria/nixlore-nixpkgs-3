From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avr-*: split avr-gcc-libc into separate packages
Date: Wed, 06 Sep 2017 00:30:16 +0000
Message-ID: <29007.c327340136@nixpkgs.nixlore.dev>
In-Reply-To: <29007@nixpkgs.nixlore.dev>
References: <29007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29007#issuecomment-327340136
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that my own project at [danielfullmer/tmk_keyboard](https://github.com/danielfullmer/tmk_keyboard) builds with this PR---with the addition of the mcu-specific CFLAGS as described in 6a458c1. I agree, it would be much more convenient if avr-gcc can just figure out the correct includes as it seemed to do previously.

Also, is this going to change again when @Ericson2314 's  cross-compilation PRs are all merged? It would be nice if whatever interface we expose can remain constant for downstream derivations. For instance, would it be valuable to keep `avrgcclibc` as a convenience wrapper around the individual packages? My cross-compilation knowledge is severely lacking, so I'd be interested in comments on the proper direction for this stuff.
