From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [16.09] wayland: revert global version back to 1.9 [-> staging]
Date: Sun, 02 Oct 2016 18:47:40 +0000
Message-ID: <19168.c250987797@nixpkgs.nixlore.dev>
In-Reply-To: <19168@nixpkgs.nixlore.dev>
References: <19168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19168#issuecomment-250987797
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I understand, if it needs wayland > 1.9, that code path will eventually call something in the drivers that is not there if the drivers were not compiled with wayland 1.9.. As I said, this will only show at runtime.

@vcunat contended that some programs only link against Wayland for certain symbols. You would have to ask him. I don't understand how his workaround fixed anything for anyone.

> I don't see how a seperate mesa for non nixos users will fix our issues?

So they can have programs that work with their older system drivers.

> The problems happened for nixos users as far as I remember. And only when they used different nixpkgs revisions for their system and their user env.

If that's the case, then this only happens to people using `nix-env`. The whole idea idea of `nix-env` is fundamentally broken. We should not subsidize users who are doing the wrong thing (using `nix-env`) at the cost of users who are not (by breaking NixOS). As far as I am concerned, removing Wayland 1.9 is the correct way to go. Certainly, KDE 5 will not work until we do this, i.e. you will not get a channel update.

> This is already reverted partially

Only on 16.09.
