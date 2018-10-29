From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/networking: do not copy /etc/rpc on non-glibc systems
Date: Mon, 29 Oct 2018 15:02:54 +0000
Message-ID: <49311.c433944604@nixpkgs.nixlore.dev>
In-Reply-To: <49311@nixpkgs.nixlore.dev>
References: <49311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49311#issuecomment-433944604
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See comment on previous PR: https://github.com/NixOS/nixpkgs/pull/49218#issuecomment-433943083 (probably should have posted it here instead, sorry).

Although currently AFAIK NFS doesn't work w/musl (since we upgraded it), but that shouldn't be especially hard to fix.  The major blocker for many things is librsvg -> rust, which mostly needs someone to create+host a musl-based rust bootstrap tarball -- possibly starting with those available in various musl-based distributions, and applying and fixes to rust that may be needed (not sure which these are for latest versions).
