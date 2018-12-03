From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable hasn't updated for 2 weeks
Date: Mon, 03 Dec 2018 17:07:25 +0000
Message-ID: <49384.c443787690@nixpkgs.nixlore.dev>
In-Reply-To: <49384@nixpkgs.nixlore.dev>
References: <49384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49384#issuecomment-443787690
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lately I relatively often see transient nixos test errors from `packet-epyc-1`; I suspect it may get overloaded occasionally.

I can only guess why that happens.  One possibility: some derivations don't use `make -l$NIX_BUILD_CORES` or similar &ndash; I find that very annoying locally, as I have a cheap 16-threaded desktop and 16*16 is way too much (`--cores` + `--max-jobs`).
