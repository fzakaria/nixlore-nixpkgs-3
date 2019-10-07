From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zfs: only enable trim if zfs is enabled
Date: Mon, 07 Oct 2019 10:10:18 +0000
Message-ID: <70601.r298025118@nixpkgs.nixlore.dev>
In-Reply-To: <70601@nixpkgs.nixlore.dev>
References: <70601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70601#pullrequestreview-298025118
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested that zpool-trim.service is now not started on my non-ZFS systems. Thanks!

Note that this makes the logic for zpool-trim different than the one implemented for the other ZFS services in that file. For example, `enableZfs` is defined to be enabled if `inuse || enableAutoSnapshots || enableAutoScrub`, without taking zpool-trim into account. IMHO `enableAutoSnapshots` and `enableAutoScrub` should be removed from the `enableZfs` boolean, but I don't have a clear understanding of the consequences or how much it would break.

Reviewed-by: delroth <delroth@users.noreply.github.com>
