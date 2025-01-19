From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Sun, 19 Jan 2025 09:42:45 +0000
Message-ID: <23926.c2600782498@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-2600782498
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to move this forward, what would be the best way to fix this?
There are probably a few easier cases, where you garbage collected all generations except the last one and where it could be argued that removing all kernel images except one before rebuilding the current system would be acceptable. I don't think we want/can to do this in the nix-collect-garbage command because that is also for Nix and not only NixOS? But nixos-rebuild could probably reorder it's commands and delete first and then install the new kernel?

What remains is if somebody does not even have space for two kernels and a rebuild creates a new kernel but I would say let's not fix that because I think it's not possible while keeping our rollback abilities.
