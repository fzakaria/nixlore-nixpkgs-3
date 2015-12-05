From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC is too big
Date: Sat, 05 Dec 2015 16:31:14 +0000
Message-ID: <8390.c162218454@nixpkgs.nixlore.dev>
In-Reply-To: <8390@nixpkgs.nixlore.dev>
References: <8390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8390#issuecomment-162218454
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back when GHC only did static linkage, I recall that running `strip` shrank things significantly. I wonder if those massive .a files could be un-`ar`'d, `strip`ped, and then put back together for any sort of size improvement.

@vcunat .hi files are interface metadata files that GHC uses to keep track of what's in the corresponding objects.

Also, cc @thoughtpolice who's the primary GHC maintainer and might have ideas on what we can do to to improve this.
