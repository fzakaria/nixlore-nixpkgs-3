From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Thu, 18 Feb 2016 16:08:34 +0000
Message-ID: <9415.c185794138@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-185794138
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope we can come up with something that also works outside of NixOS.

It would, in particular, be nice to avoid paths like _/run/opengl-driver{,-32}/lib_ showing up in the Nix expressions as changing them to something more appropriate for non-NixOS environments means you can't use the binary cache.  To that end I would suggest either
1. stick it under a _nix_ prefixed directory (e.g., _/run/nix/..._ or _/nix/run/..._) as this is less likely to be objectionable on a non-NixOS system, or
2. parameterize it in the expressions and have hydra build a NixOS version using _/run/..._ and something else more friendly for non-NixOS such as _/nix/run/..._.

With regard the `LD_LIBRARY_PATH`, possibly we should be doing the indirection through something like the `xorg_sys_opengl` package.  That is, a package that provides symlinks from the store directly to outside libraries or (better) symlinks from the store to a second level of indirection symlinks like _/run/opengl-driver{,-32}/lib_ that then symlink to the final libraries.
