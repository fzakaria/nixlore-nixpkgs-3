From: "melg8" <melg8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My `/nix/var/nix/gcroots/profiles` symlinks to `/mnt/nixos/nix/var/nix/profiles` instead of just `/nix/var/nix/profiles`
Date: Fri, 23 Apr 2021 18:15:51 +0000
Message-ID: <73812.c825835134@nixpkgs.nixlore.dev>
In-Reply-To: <73812@nixpkgs.nixlore.dev>
References: <73812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73812#issuecomment-825835134
X-GitHub-Login: melg8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is still exists, not only that, it's behavior is different for my host system, and for build of docker image inside another docker image:
diffoscope shows: ./nix/var/nix/gcroots/profiles symlink 
- destination:·/build/layer/nix/var/nix/profiles  # for host system
- destination:·/tmp/nix-build-docker-layer-cit.drv-0/layer/nix/var/nix/profiles # for build inside docker
So it's affects reproducibility of build for my docker image.
