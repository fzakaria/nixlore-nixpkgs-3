From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Thu, 23 May 2019 05:28:30 +0000
Message-ID: <48337.c495072764@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-495072764
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up everyone: After testing this in a few production instances, it seems that some browsers still get cache hits for new store paths (and changed contents) for some reason. I highly suspect that it might be due to the `last-modified` header (as mentioned in https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-451644084).

Going to test this with `last-modified` disabled for a little while and if this is the case I think we should improve that patch by disabling `last-modified` if serving from a store path.
