From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/release-combined.nix: fix tested/supportedSystems (master version of #82886)
Date: Sat, 28 Mar 2020 07:28:59 +0000
Message-ID: <83249.c605408317@nixpkgs.nixlore.dev>
In-Reply-To: <83249@nixpkgs.nixlore.dev>
References: <83249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83249#issuecomment-605408317
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we need some overall thought on the design we have around the jobsets and channels with regards to platforms.  Currently we seem to be stuck half-way between separated and integrated aarch64.

For instance, if I were aarch64 user, I wouldn't really know what channel/commit to follow.  The channel-advancing jobsets like [trunk-combined](https://hydra.nixos.org/jobset/nixos/trunk-combined) only contain aarch64 tests but no packages, so channels might advance before most binaries are there :man_shrugging:  There are separate jobsets to get most aarch64 binaries (e.g. [release-20.03-aarch64](https://hydra.nixos.org/jobset/nixos/release-20.03-aarch64) which is currently stuck due to this eval error, but that's a detail), but I see no convenient way to "follow" these without a channel/branch.

Well, maybe I'm missing something and you can correct me...
