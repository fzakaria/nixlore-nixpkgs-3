From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipfs: workaround for upstream bug; other small fixes
Date: Mon, 20 Apr 2020 12:18:03 +0000
Message-ID: <29133.c616515601@nixpkgs.nixlore.dev>
In-Reply-To: <29133@nixpkgs.nixlore.dev>
References: <29133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29133#issuecomment-616515601
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vojta001 Turns out we still need `ipfs repo fsck` because the daemon is still dying to systemd and leaving behind the `/var/lib/ipfs/api` lockfile. I can't be bothered to chase down why; trying to report bugs upstream has proven highly unproductive.
