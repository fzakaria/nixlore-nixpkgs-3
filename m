From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Fri, 05 Dec 2014 13:40:39 +0000
Message-ID: <5078.c65790669@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-65790669
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Normal users can still run nix-env and take advantage of chroot builds.

Chrooting is optional anyway. We must make a package definition works in non-chroot environments.

> IMHO, the flock call should wrap the find_free_servernum bit, but not the entire script. Then the -a option would do the right thing.

flocking `find_free_servernum` and creating a lock file (say `/tmp/.xvfb_run$i.lock`) inside the function is better than the current implementation and works for the cran-packages. If we could patch Xvfb to makef it choose a display number, it would be more robust.
