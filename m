From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: add lz4 dependency
Date: Sat, 06 Oct 2018 21:11:16 +0000
Message-ID: <47922.c427606602@nixpkgs.nixlore.dev>
In-Reply-To: <47922@nixpkgs.nixlore.dev>
References: <47922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47922#issuecomment-427606602
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What feature does adding lz4 activate (other than compression for sbcast)?

That's the only one I can see, but I'll admit I have an ulterior motive: I'm trying to compile this pkg on RedHat without sandboxes, and without specifying the NixPkg `lz4` it's finding the system one and getting itself confused half-way through the build.  Strangely it succeeded with a mix of system and nix lz4's when I added the configure flag and didn't have `lz4.dev`, but I've now also built it successfully at home on NixOS.
