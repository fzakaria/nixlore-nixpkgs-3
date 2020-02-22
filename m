From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_0_2: mark as insecure; fixes #77503 (kinda)
Date: Sat, 22 Feb 2020 03:53:31 +0000
Message-ID: <80746.c589914852@nixpkgs.nixlore.dev>
In-Reply-To: <80746@nixpkgs.nixlore.dev>
References: <80746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80746#issuecomment-589914852
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be fine merging this into master, but disagree with backporting it to 20.03 - that should have been done before the branchoff IMHO.

Yes it should have, this was one very important milestone that we missed.
We're supposed to remove EOL attributes before freeze.

But as @alyssais stated

> I think it would be a shame to ship a release with an unmaintained OpenSSL and no warning about that. 

I agree with this. I think it would be an understandable exception to the freeze. What do you think @disassembler?

And about:

> I'd propose keeping openssl_1_0_2 in 20.03 as-is (and mark it as insecure if/when there's an advisory without a fix)
> 
> We probably could be backporting commits moving packages to a more recent openssl (to prepare for the fallout if it gets insecure), but with all the ZHF effort ongoing for 20.03, I don't really feel like we should fail another 161 packages on x86_64-linux.

I think that amounts to the same work we'd have to do already, just more gradual?

1. Move as many packages as possible to recent openssl
2. Mark it as insecure
(...tangentially, it would be better if it wasn't there at all)

There is no current advisory though, so I understand where @flokli is coming from since its spread is 161+87 breakages. But I'm betting that number can be reduced greatly with just a few fixes.

We could make use of the buildfarm to see how much is broken. That'd be a Hydra jobset of this PR, and I think a commit substituting `openssl_1_0_2` references with `openssl` could be useful also.

And users can still permit an insecure package using `openssl_1_0_2`, but it will be a source build.
