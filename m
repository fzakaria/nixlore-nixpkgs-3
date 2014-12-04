From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Thu, 04 Dec 2014 16:16:54 +0000
Message-ID: <5078.c65657076@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-65657076
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The use of a chroot requires that Nix is run as root.

Actually, it quite sufficient for `nix-daemon` to run as root. Normal
users can still run `nix-env` and take advantage of chroot builds.

> `xvfb-run` with `-a` option allocates a fresh display number for the server. Unfortunately, allocation logic below simply scans lock files in `/tmp` but not create a lock file. `Xvfb` does create the lock file with given display number. If two processes try to allocate display numbers simultaneously, they result in the same display number.

Wouldn't it be best to report that kind of issue to the authors of `xvfb-run` so that they can fix the problem for the benefit of everyone? I mean, this sounds like a genuine bug in the implementation of the `-a` flag -- that's not a probem that's specific to Nix.
