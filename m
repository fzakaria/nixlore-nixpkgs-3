From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 09:42:33 +0000
Message-ID: <45432.c414975292@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-414975292
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64` failure of `texlive.bin` is unrelated. `xindy` reqires `clisp`, which [is broken on aarch64](https://hydra.nixos.org/job/nixpkgs/trunk/clisp.aarch64-linux/all).

But let's see if `texlive.bin.core` builds on all platforms - this shouldn't take too long:
@GrahamcOfBorg build texlive.bin.core
