From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Split the all-packages.nix file
Date: Mon, 13 Jul 2015 16:49:17 +0000
Message-ID: <8801.c120991177@nixpkgs.nixlore.dev>
In-Reply-To: <8801@nixpkgs.nixlore.dev>
References: <8801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8801#issuecomment-120991177
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there was already a branch attempting mostly eliminate the big list via `readDir` and friends. I'd love it if it worked. Main thing to watch out for is being as lazy as possible so you don't accidentally traverse the entire filesystem with every evaluation, and providing a sensible overrides mechanism when you don't just want to pass in the default values in the `callPackage` scope.

I feel a bit more torn about just splitting it into smaller files, since I then no longer have an easy place to search for everything, and still have to manually maintain a big list o' stuff.
