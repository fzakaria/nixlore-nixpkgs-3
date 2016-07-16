From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Keep trying root import until it works
Date: Sat, 16 Jul 2016 14:32:59 +0000
Message-ID: <16901.c233133104@nixpkgs.nixlore.dev>
In-Reply-To: <16901@nixpkgs.nixlore.dev>
References: <16901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16901#issuecomment-233133104
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed 1 of 1 files at r1.
Review status: all files reviewed at latest revision, 1 unresolved discussion.

---

_[nixos/modules/tasks/filesystems/zfs.nix, line 239 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/16901#-KMo6TPqc_k0HwDAKzxX-r1-239:-KMo6epjZjU_rmtFFGhw:-1261456103) ([raw file](https://github.com/nixos/nixpkgs/blob/1bd70e5d4bcec75f4461588910dfd0fdbc45fd9b/nixos/modules/tasks/filesystems/zfs.nix#L239)):_

*Previously, Baughn (Svein Ove Aas) wrote…*
> 1. Yep. I doubt it'd be a problem, but if desired I can drop them into an array and print all of them on failure.
> 2. True. That's deliberate; it chops ~2 seconds off my boot sequence, and I don't _think_ it'd break anything, but I'll admit I could be wrong.
> 3. I tested the overall code pretty thoroughly. What this line does is:
>    - Redirect stderr to stdout (2>&1)
>    - Put that output in $msg for later
>    - And retry the import until it succeeds, of course.
>
> Variable assignments have the same return code as the code they're wrapping, if any.
>
> Seems fine. I use ZFS on my root drive, so I suppose I could test this in real life. My root drive though is 3 spinning disks, so not the NVMe problem. I can only provide evidence it doesn't break it :)

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/16901)_
