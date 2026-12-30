From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Deterministic NixOS rw-etc mount ordering
Date: Wed, 30 Dec 2026 12:59:45 +0000
Message-ID: <570131.r6560530724@nixpkgs.nixlore.dev>
In-Reply-To: <570131@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131#pullrequestreview-6560530724
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

The only thing I was thinking, is that we should probably add `/.rw-etc` to `pathsNeededForBoot` in `nixos/lib/utils.nix`, next to `/etc`, to make sure that it always gets mounted in initrd if it exists.
Could you add that as a separate commit?

Reviewed-by: r-vdp <r-vdp@users.noreply.github.com>
