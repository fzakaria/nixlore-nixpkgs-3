From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/release-combined.nix: fix tested/supportedSystems (master version of #82886)
Date: Fri, 03 Apr 2020 18:34:52 +0000
Message-ID: <83249.c608596246@nixpkgs.nixlore.dev>
In-Reply-To: <83249@nixpkgs.nixlore.dev>
References: <83249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83249#issuecomment-608596246
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe we need some overall thought on the design we have around the jobsets and channels with regards to platforms. Currently we seem to be stuck half-way between separated and integrated aarch64.

We were talking about that lightly on `#nixos-aarch64` and determined it was too late to combine aarch64-linux into the main channel for the 20.03 release cycle.

Though, now that we **can** we would like to make aarch64-linux part of the main eval. The previous issue with the GC being unable to cope with the full list of package was what was preventing this to be done. Now that it is fixed (with the string job names) we should be good to go for 20.09
