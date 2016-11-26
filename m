From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: openssl: add ubuntu version symbols to openssl-steam
Date: Sat, 26 Nov 2016 00:03:46 +0000
Message-ID: <20721.c263034130@nixpkgs.nixlore.dev>
In-Reply-To: <20721@nixpkgs.nixlore.dev>
References: <20721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20721#issuecomment-263034130
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a huge patch. Could it be fetched using fetchurl instead of keeping it in tree?

I pulled it out of the ubuntu src tarball.  I could probably find a way to automate that, but I'm not sure how reliable it would be (are there suitable permalinks?).  It's 100kb and 4k lines, and 25kb gzipped.  It's basically just a list of all public symbols grouped by the version where they were introduced.

I'll do a bit of investigating to see if it's machine-generated and who/what maintains it.

> How is this patch going to be maintained? We frequently need to do urgent OpenSSL upgrades so we don't want to have figure out how to update this patch first.

It shouldn't require any maintenance (for this purpose) unless you are trying to roll-back to pre-1.0.2, or if the steam runtime moves to a newer version, and even then it could only break things in steam-land that need the new symbols.

> Maybe this patch can be applied to the OpenSSL used by Steam only? It does not seem relevant anywhere else.

That's what's happening with this patch.  It should have zero impact outside of the steam chroot environment.
