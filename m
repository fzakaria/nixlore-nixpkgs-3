From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl-utils: init at 1.1.20
Date: Mon, 29 Oct 2018 14:59:08 +0000
Message-ID: <49218.c433943083@nixpkgs.nixlore.dev>
In-Reply-To: <49218@nixpkgs.nixlore.dev>
References: <49218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49218#issuecomment-433943083
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're interested in NixOS'ing w/musl, you may be interested in this branch: https://github.com/dtzWill/nixpkgs/tree/nixos-musl-staging

It's a bit messy but since it contains fixes for issues like the `/etc/rpc` problem, thought I'd share :).

I'll note that for `/etc/rpc` (see the commit history, although be warned the branch is rebase'd often) things break without it entirely and in particular the glibc `/etc/rpc` has a `portmapper` entry that was needed for, IIRC, NFS.  I previously looked at grabbing this file from `/etc/rpc/` but lack of this value was problematic, although likely easy enough to workaround.
