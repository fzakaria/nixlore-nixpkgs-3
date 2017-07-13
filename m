From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer builds derivations on host store
Date: Thu, 13 Jul 2017 18:55:09 +0000
Message-ID: <27307.c315170093@nixpkgs.nixlore.dev>
In-Reply-To: <27307@nixpkgs.nixlore.dev>
References: <27307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27307#issuecomment-315170093
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! I've been pondering this issue myself. My work-around has been to install as little as possible, and then once installed add the remaining packages. That's for a release-17.03 install; when I tried an unstable ISO I couldn't get it to install at all with only 2GB of RAM available.

I've thought about...

1. Temporarily utilizing the swap partition by placing a filesystem on it and making it the rw part of the unionfs.
2. For USB flash-drive installs, utilize a partition on the remaining space as the rw part of the unionfs.

But to generalize the concept, perhaps it's possible to pass a parameter via the boot-loader to tell whatever script sets up the Nix store unionfs to mount the filesystem at the specified block device.
