From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: replace npm2nix with node2nix
Date: Wed, 08 Nov 2017 15:41:28 +0000
Message-ID: <31381.c342856695@nixpkgs.nixlore.dev>
In-Reply-To: <31381@nixpkgs.nixlore.dev>
References: <31381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31381#issuecomment-342856695
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 @yegortimoshenko I haven't studied this solution in detail yet. I think it's a practical/workable solution for some categories of NPM packages (most notably end-user packages without any complex dependencies), but I don't think it is a robust solution for every project -- I can already think of some projects where more is needed than just a drop-in replacement for the`node_modules/` folder.

However, since packaging support for NPM 5.x is still missing in `node2nix` (I'm still working on this, but this requires a very different kind of solution), this fetcher (so far) is the only solution we have for integrating the newest NPM with Nix to some extent.

So the fetcher is not a useless solution, but I also believe we need a more robust facility with features on par with what `node2nix` currently provides.

I will come back to this (hopefully) soon.
