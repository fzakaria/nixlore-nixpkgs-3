From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zfs: only enable trim if zfs is enabled
Date: Tue, 08 Oct 2019 12:46:06 +0000
Message-ID: <70601.c539495714@nixpkgs.nixlore.dev>
In-Reply-To: <70601@nixpkgs.nixlore.dev>
References: <70601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70601#issuecomment-539495714
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that this makes the logic for zpool-trim different than the one implemented for the other ZFS services in that file. For example, `enableZfs` is defined to be enabled if `inuse || enableAutoSnapshots || enableAutoScrub`, without taking zpool-trim into account. IMHO `enableAutoSnapshots` and `enableAutoScrub` should be removed from the `enableZfs` boolean, but I don't have a clear understanding of the consequences or how much it would break.

The Autosnapshot/autoscrub services are now only enabled if `zfs` is somehow used in the system.
