From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: make autoScrub not prevent shutdown or suspend
Date: Sun, 16 Feb 2020 21:31:20 +0000
Message-ID: <80141.c586756487@nixpkgs.nixlore.dev>
In-Reply-To: <80141@nixpkgs.nixlore.dev>
References: <80141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80141#issuecomment-586756487
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported this onto the release-19.09 branch, there it works fine both with shutdown and suspend.

It would be nice if the scrubbing was resumed/ started again after resuming from suspension. But if this was not trivial to achieve, I'd be in favour of merging this without resumption support. Maybe we can still sneak this into 20.03, @worldofpeace? It'd be a shame if this small bugfix only reached stable in September.
