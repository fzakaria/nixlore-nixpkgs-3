From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix doesn't seem to work with recent Hydra / restricted eval mode
Date: Tue, 27 Feb 2018 22:47:54 +0000
Message-ID: <35207.c369054976@nixpkgs.nixlore.dev>
In-Reply-To: <35207@nixpkgs.nixlore.dev>
References: <35207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35207#issuecomment-369054976
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know which commit was involved.   The versions of hydra and nix-unstable in the tree are closely intertwined, so I think having a whole separate checkout of nixpkgs is the easy way forward, rather than trying to roll back hydra, nix-unstable, and all of the various things they may have been depending on any given point in time.  It looks like a tough problem - I'm pretty happy I've got the option to grab a local version of nixpkgs for this issue and move forwards.

My rough understanding is that `callCabal2nix` uses import-from-derivation, and apparently that is bad, and the new restricted eval mode rules it out.  I'm not sure if it really counts as a hydra breakage instead of perhaps indicating the need for a new way of doing `callCabal2nix`.
