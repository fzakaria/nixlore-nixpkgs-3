From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev service: generate hwdb database from all udev packages
Date: Mon, 01 Feb 2016 12:00:20 +0000
Message-ID: <12724.c177938215@nixpkgs.nixlore.dev>
In-Reply-To: <12724@nixpkgs.nixlore.dev>
References: <12724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12724#issuecomment-177938215
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increases in closure size affect how long it takes to deploy a machine via NixOps, etc. Also, when cached data is stored in /var/cache, we store only one version at a time; by contrast, keeping it in the Nix store might cause us to store many different versions (in the worst case, one for each generation of the system profile).

In the case of hwdb.bin, the size of ~6 MB is not a huge problem, but not entirely trivial either.

As an aside (regarding the immutable /etc): we used to keep hwdb.bin in /var, but for some reason that's no longer the case, even though the systemd Nix expression still has `makeFlags = "hwdb_bin=/var/lib/udev/hwdb.bin"`.
