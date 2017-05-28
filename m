From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub installer: remove old kernels before copying new ones.
Date: Sun, 28 May 2017 19:52:03 +0000
Message-ID: <26165.c304536201@nixpkgs.nixlore.dev>
In-Reply-To: <26165@nixpkgs.nixlore.dev>
References: <26165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26165#issuecomment-304536201
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg I feel that the first case is the same that I was initially worried about, but in the end I think it's handled correctly because on final `nixos-rebuild switch` only kernels `kernelB{1..N-1}` will be removed. The last kernel won't be because when `nix-collect-garbage` runs B_n will be the current active profile so it won't be collected. So even if you cut the power in the middle of that you'd be left with working B_n.

If I understand correctly `nixos-rebuild test` doesn't create new profile symlink (only adds a GC root) so in the second case you'll have `configB` as the last profile configuration and it won't be GCed.
