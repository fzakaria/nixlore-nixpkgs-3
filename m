From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: move from /var to /var/lib
Date: Sun, 14 Jun 2020 13:03:22 +0000
Message-ID: <85317.c643763866@nixpkgs.nixlore.dev>
In-Reply-To: <85317@nixpkgs.nixlore.dev>
References: <85317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85317#issuecomment-643763866
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we make unstable installs default to `20.09`? That sounds broken, I'd have expected them to start with a stateVersion of `20.03`. IMO either linking from `/var` to `/var/lib` in the migration script or gating on `20.09` are good -- AFAIK we always use the next release's stateVersion when doing backwards-incompatible changes

Yeah, we should probably only update the `stateVersion` rendered by `nixos-generate-config` immediately before the release, but this is probably a discussion that should be done outside the release.

I'd also be fine with not having it conditional on stateVersion, but then it should really live in `preStart`, and add a comment linking to this issue, and stating it's for migration of that file.
