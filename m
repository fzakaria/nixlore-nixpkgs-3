From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Sun, 28 Jun 2020 21:23:22 +0000
Message-ID: <79391.c650823725@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-650823725
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, currently there are only 5 broken packages when comparing against `staging-next`: https://hydra.nixos.org/eval/1596568?compare=staging-next#tabs-now-fail


* `gcc49` (and related things) are fixed in 7d2de83 
* `swift` is fixed in 028d68a

`itk` breaks due to an `Illegal Instruction` error, but builds locally for me, so this seems unrelated.

@FRidh @vcunat I'd propose to proceed like this:

* Start another eval of the `glibc231` jobset with `aarch64-linux` enabled to make sure that there aren't any bigger regressions (One of you has to update the jobset config for this)
* Rebase onto `staging` and gather some feedback.
* Merge to `staging`

Are there any different opinions or other issues with this?
