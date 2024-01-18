From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it still worth splitting up gcc/gfortran/etc. into completely separate derivations?
Date: Thu, 18 Jan 2024 06:49:35 +0000
Message-ID: <24708.c1897899360@nixpkgs.nixlore.dev>
In-Reply-To: <24708@nixpkgs.nixlore.dev>
References: <24708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24708#issuecomment-1897899360
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our gcc expression (all versions of it) is (understandably) fairly complicated today, but it also has many booleans for enabling java, ada, vhdl, objective c, and fortran.

I think the booleans will always be necessary since

1. not every language frontend works on every platform
2. we need at least `--languages=c` (only) and `--languages=c,c++` (only) for bootstrapping, so `langC` and `langCC` will always be around.

However:

> I'm wondering, if it's as necessary given multiple outputs nowadays?

Separate outputs from a single build would be nice, but I don't think gcc's build machinery supports splitting up the build products into a separate `--libdir=` for each language, does it?  If upstream has a supported way to make it do this then we could try moving to a single big multi-outpath build.

The other issue is that debugging cyclic references between outputs of a single derivation is a massive headache at the moment... cppnix's error message gives no hint as to which files the cycle passed through, and very helpfully deletes all the evidence if you're using remote builders. :(
