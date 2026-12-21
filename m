From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tailscale: tailscaled-set does not run on nixos-rebuild switch
Date: Mon, 21 Dec 2026 08:48:31 +0000
Message-ID: <570148.c7906680285@nixpkgs.nixlore.dev>
In-Reply-To: <570148@nixpkgs.nixlore.dev>
References: <570148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570148#issuecomment-7906680285
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking this on! I’d explain the ordering cycle in the PR description and link to #566155 

I wouldn’t open a separate issue yet. If the new order for `tailscaled-set` creates a cycle through `tailscale-serve`, I’d fix that in the same PR. If your fix doesn’t require changes to `tailscale-serve`, I’d check the offline boot delay separately and open an issue if you can reproduce it

One option to check is to keep `tailscale-serve` wanted by `multi-user.target` but order it after the target. I haven’t tested that. I’d check that `nixos-rebuild switch` applies the flags without a `tailscaled` restart. I’d also check that an offline boot with `authKeyFile` and Serve enabled reaches `multi-user.target` without waiting for autoconnect
