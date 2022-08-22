From: "marenz2569" <marenz2569@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-optimise-store causes make-disk-image.nix to fail
Date: Mon, 22 Aug 2022 11:28:49 +0000
Message-ID: <44375.c1222223178@nixpkgs.nixlore.dev>
In-Reply-To: <44375@nixpkgs.nixlore.dev>
References: <44375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44375#issuecomment-1222223178
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same problem. Deleting `$root/nix/store/.links` in [nixos/lib/make-disk-image.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-disk-image.nix) before `cptofs` solved it. Apparently cptofs does not check if files are hard links when creating the new file system for the disk-image. Therefore it creates more inodes than were calculated and it fails.
A workaround would be to set `additionalSpace` to something high like 2G, but this just creates unnecessarily large images.
