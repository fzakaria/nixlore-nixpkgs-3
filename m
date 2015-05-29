From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azul-zulu: New package
Date: Fri, 29 May 2015 05:45:28 +0000
Message-ID: <8041.c106697026@nixpkgs.nixlore.dev>
In-Reply-To: <8041@nixpkgs.nixlore.dev>
References: <8041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8041#issuecomment-106697026
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Still not super convinced that it makes much sense here. Certified build makes more sense to me in a nondeterministic world where we don't really know that if I download the source and install it, that it's getting exactly what we want it to get for dependencies. Nix doesn't have that problem. Furthermore, even assuming the certified build had value, if you go and take a certified build and `patchelf` it to point it at the dependencies we provide, isn't that negating some of the benefit?
2. Will they give me commercial support on a distro they've never heard of that doesn't look anything like distros they have heard of?
3. Are they responding quickly by making their own patches whose source they don't release? In that case I can see value. If they release the patches, we can incorporate them into our source expressions as easily as they can.

I'm really not trying to be difficult, but NixOS is probably 99% a source-based distro, and it pains me to see a binary make it in for reasons that still don't make sense to me. Source makes it easier to audit changes, trust machines, and not have to go trust third-party builders (I can build everything myself if I so choose). We occasionally relax that convention by necessity for proprietary software, but it still strikes me as very odd to intentionally avoid the source builds and place trust in a third party.

It ultimately feels like Azul is doing part of what a distro does: people pay e.g., Red Hat to vet/build a consistent, trustable (assuming you trust RH), reviewed subset of the open source world. We could probably cobble together a generic Nix RPM installer if we really wanted to, for those people who already trust Red Hat and the software they build, but I think such an effort would be misguided for the same reasons. Does that make sense?
