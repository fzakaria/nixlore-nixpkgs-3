From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/networking: do not copy /etc/rpc on non-glibc systems
Date: Mon, 29 Oct 2018 15:14:42 +0000
Message-ID: <49311.c433949237@nixpkgs.nixlore.dev>
In-Reply-To: <49311@nixpkgs.nixlore.dev>
References: <49311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49311#issuecomment-433949237
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those commits I pushed might not be helpful if so definitely feel free to drop them.

> Although currently AFAIK NFS doesn't work w/musl (since we upgraded it), but that shouldn't be especially hard to fix. The major blocker for many things is librsvg -> rust, which mostly needs someone to create+host a musl-based rust bootstrap tarball -- possibly starting with those available in various musl-based distributions, and applying and fixes to rust that may be needed (not sure which these are for latest versions).

This should just effect native built Musl though right? The cross built stuff should be able to cross compile librsvg (someone was working on cross support for rust recently). Not to completely discourage the effort of getting Rust-based Musl bootstrap but it can become a maintenance burden over time. We have a couple of self-hosted compilers in Nixpkgs now and I'm hoping we can find a better solution than making double bootstrap tools for each one.
