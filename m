From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Mon, 17 Feb 2020 18:33:08 +0000
Message-ID: <79548.c587114420@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-587114420
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry, but I am still not able to build it locally using your pull request. I am really puzzled that this actually worked in the `ci`. Is the `ci` using samtools 1.9 or 1.10? hm.. by `pinning` the htslib and samtools versions, is this something I should do before I try to build it locally? Or should this be taken care of in the derivation?

Building pysam 0.15.4 using version 1.9 of samtools and htslib works fine for me locally. I also think upgrading to pysam 0.15.4 probably would work for for `truvari` and `deeptools`. I'll try to have a go tomorrrow :-)

I think I'll create a PR for making htslib and samtools generic. I have a lot of tools depending on different versions of these libraries, and I think it will be impossible to make all of these libraries staying up to date (unfortunately). Although, it's amazing that `nixpkgs` actually makes this possible!

I agree that we should try to make `pysam` handle the cython downgrade problem!

Thanks a lot so far @unode !!  :-)
