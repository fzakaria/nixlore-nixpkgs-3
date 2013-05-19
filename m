From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add quodlibet-2.5: GTK+ based music player written in Python
Date: Sun, 19 May 2013 08:59:02 +0000
Message-ID: <481.c18114568@nixpkgs.nixlore.dev>
In-Reply-To: <481@nixpkgs.nixlore.dev>
References: <481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481#issuecomment-18114568
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Phreedom: I already thought about this style of wrapping (the wrapping info would probably be in nix-support folder), it could be even for all dynamic libs. There's a disadvantage that you couldn't directly run applications that weren't in an env... you would have to create some temporary env or something.

I was thinking of this for normal dynamic linking, because minor library updates would cause _no binary change_ in the package (as in other distros). Only the rebuild would check that there's really no change and the wrapper would switch to the new library versions... that could save much space on disk for normal maintenance/bugfix updates, without breaking purity -- the old wrappers would just still link to old libs as before. However, we would need the _intensional model with hash rewriting_ (see the thesis, chapter 6 http://nixos.org/~eelco/pubs/phd-thesis.pdf ).

Anyway, I would be in favor of intensional store for more reasons. @edolstra: do you think this could be the future of nix?
