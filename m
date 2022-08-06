From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Sat, 06 Aug 2022 07:03:49 +0000
Message-ID: <30336.c1207163222@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-1207163222
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @iavael.

Also, apparently Nix doesn't let build outputs hard link to dependencies (https://github.com/NixOS/nix/issues/1272), so deduplication might be hard. It might be better to just rely on `nix-store --optimize` for now.

Also, I made a repo at https://github.com/io12/nix-flatpak. I think it mostly works, but it's really slow. It takes ~5 hours for me to install a Flatpak vs a few minutes without Nix. I'm not really sure why, maybe something about how `fetchOstree` is implemented? The build also hits the open file limit, but running `ulimit -n unlimited` before building fixes this.
