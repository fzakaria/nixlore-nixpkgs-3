From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive add custom .sty file
Date: Wed, 23 Dec 2015 08:42:42 +0000
Message-ID: <11893.c166834399@nixpkgs.nixlore.dev>
In-Reply-To: <11893@nixpkgs.nixlore.dev>
References: <11893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11893#issuecomment-166834399
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I first forgot you need `pname` and `tlType`. `tlType = "run"` is the correct one, meaning stuff useful for running tex\* commands; in `pname` you can have any string, preferably without version and not colliding with any TeX Live package name.

That setup hook... was copied from the old `texLive` infrastructure, as I didn't know if some packages used it or needed it. Now I see I didn't do it properly, so I might as well remove it. I don't know &ndash; I certainly don't have any plans yet for the hook or passing `$TEXINPUTS`.
