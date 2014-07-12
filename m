From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: Allow booting nixos from a subdirectory of the root device
Date: Sat, 12 Jul 2014 16:47:31 +0000
Message-ID: <3143.c48817385@nixpkgs.nixlore.dev>
In-Reply-To: <3143@nixpkgs.nixlore.dev>
References: <3143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3143#issuecomment-48817385
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok the problem is that, for example, /nix/store needs to be mounted **after** / is being mounted. Now that conflicts logically with /mnt/root that needs to be mounted **before** / in my case.
The reality is that such automatic dependencies are hard to get right. Shall /mnt/root be mounted after or before /? It's correct either way @edolstra from the most generic view point.

Can we add an initrdMountAfter option in the file system? It should be clear it has nothing to do with systemd. We can even `assert initrdMountAfter != null -> neededForBoot`.
