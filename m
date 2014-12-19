From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a script to add git branches for each channel.
Date: Fri, 19 Dec 2014 21:02:42 +0000
Message-ID: <5362.c67696819@nixpkgs.nixlore.dev>
In-Reply-To: <5362@nixpkgs.nixlore.dev>
References: <5362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5362#issuecomment-67696819
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra :

> that script seems pretty complicated to me

This script is pulling channels names from 3 different locations:
- nixos.org/channels/
- nixos-version (as done previously in the documentation)
- nix-channels (registered by the user)

All of these are basically doing the same thing, which is finding the sha1, and updating the branch.  If there is some verbosity in this script, this is because it is over-commented, and that one of the idea was to avoid having no output when the script returns successfully.

Also, I added the suggestion of dead channel branches (no longer in nixos.org / in nix-channels).  Which means that if you remove a channel, the script will suggest you to remove the branch as well.

So doing more things add more code, yes.  I do not think this script is complicated.

@edolstra:

> I'd much prefer just having a git repo somewhere that people can fetch

One thing that cannot be done by a remote, is finding what are the channel associated with the current system, and the channels associated with the nix-channels.  But if we ever get a remote with such branches, then we might update this script to just pull from it.  In the mean time we do not have such repository updated by Hydra.  So unless we use this script (in which case it makes sense to merge it) to update the remote, we are not going to have it soon.

So let's merge this branch.
