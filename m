From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchdarcs fetches into a fixed build directory
Date: Mon, 12 Sep 2016 22:23:27 +0000
Message-ID: <18528.c246514421@nixpkgs.nixlore.dev>
In-Reply-To: <18528@nixpkgs.nixlore.dev>
References: <18528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18528#issuecomment-246514421
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchdarcs` is not a derivation, but a function that returns a derivation. Thus, `builder.sh` is called with `$out` set to output directory of the final package (where the final package is fetched darcs repository).

For example, the same approach is used in `fetchurl` and many other fetchers.

Though, I've followed your steps to reproduce and built both `pijul.src` and `emacsPackages.darcsum.src` (which are both `fetchdarcs`) and that worked fine.

I'm closing the issue as I believe there is no bug. Feel free to reopen if you still think otherwise (the best way is to post better SToR)
