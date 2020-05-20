From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsBefore does not recognise one filesystem as depending on another filesystem in the case of bind mounts where the source of the bind mount is not itself a mount point
Date: Wed, 20 May 2020 16:49:11 +0000
Message-ID: <86955.c631595656@nixpkgs.nixlore.dev>
In-Reply-To: <86955@nixpkgs.nixlore.dev>
References: <86955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86955#issuecomment-631595656
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also a problem when using `overlayfs` since the dependencies are specified in `options` not `device` or `mountPoint` and for this problem #86967 is not enough to fix the issue. The `fileSystem.<name>.depends` option sugested by @jakobrs in https://github.com/NixOS/nixpkgs/pull/86967#issuecomment-624207721 would solve it.

Actually the only reason the current ISO and netboot images aren't broken because of this (they use `overlayfs`) is solely because `/nix/.ro-store` and `/nix/.rw-store` comes alphabetically before `/nix/store`.
