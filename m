From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Correctly importing ZFS pools, and nixos-generate-config perl-ness
Date: Thu, 21 Jun 2018 19:03:50 +0000
Message-ID: <42178.c399210111@nixpkgs.nixlore.dev>
In-Reply-To: <42178@nixpkgs.nixlore.dev>
References: <42178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42178#issuecomment-399210111
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 'big hammer' I've got in #42269 is a better approach than requiring static configuration of the pool members, I think; it's only slightly slower than having the correct systemd dependencies would be, so we can wait for upstream.

I'm still going to try to rewrite nixos-generate-config, on the principle that probably more people can contribute if it isn't Perl. There are other changes I might like to make to it, but for now I'll be sticking to a 1:1 rewrite.

We'll see how the community feels about that in the corresponding PR, I suppose.
