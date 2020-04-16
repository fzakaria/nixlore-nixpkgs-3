From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Thu, 16 Apr 2020 06:06:36 +0000
Message-ID: <85334.c614434758@nixpkgs.nixlore.dev>
In-Reply-To: <85334@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#issuecomment-614434758
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry if I cannot use git anymore for patch management I don't want to maintain this anymore as it is too much work to fix those patches manually.

The patches are ordered alphabetically.

The idea is that you can still `git am /nixpkgs/pkgs/os-specific/systemd/*.patch` to import all these patches at once into git, then take care of rebasing, reordering, squashing etc, and replay back via `git format-patch`. This might produce some renaming noise if the gaps in the patch numbers are closed, but this should be fine.

I didn't do that while folding patches together, as in fact I mostly dropped patches and it made the diffs more readable, and for the bump from 244 to 245, touching the patches at all wasn't required, as the (reduced amount of) patches just applied.

https://github.com/NixOS/nixpkgs/issues/80038 explains why using patches instead of "magic git revs pushed somewhere" makes things easier".

On top of that, the amount of patches is only going to get down - there's quite some comments about ways to upstream more of these patches on the original wip branch (https://github.com/flokli/nixpkgs/commit/90f9b47719b5b9b73b0ad4626abf6d1975ea56cf)

I had some similar discussions with @andir who also didn't really like the patches at first, but I could convince him as long as the "import and export from and to git" stays a simple `git am path/to/*.patch`. :smiley:
