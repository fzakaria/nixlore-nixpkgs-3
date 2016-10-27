From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: fix kernel override logic
Date: Thu, 27 Oct 2016 23:37:19 +0000
Message-ID: <19855.c256799674@nixpkgs.nixlore.dev>
In-Reply-To: <19855@nixpkgs.nixlore.dev>
References: <19855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19855#issuecomment-256799674
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tk-ecotelecom I believe the solution proposed in my last comment should fix everything, but if I'm missing some other dimension to the problem, please do let me know.

As for `boot.kernelOverrides`, I'm a little reticent to add such an option. If I understand correctly, well behaved kernel packages (and I would argue that `minimal-kernel.nix` is _not_ an example of a well behaved package) should work in the presence of any overrides given in `packageOverrides`, or by setting a custom kernel via `boot.kernelPackages`. It's a little subjective, but I figured kernel patches were a common enough occurrence that they demanded their own option (I've corresponded with a number of users who wanted to quickly test out some patches but were blocked by not knowing how and where to override the package).
