From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env ignores NIX_PATH and -I
Date: Wed, 25 Oct 2017 08:11:52 +0000
Message-ID: <352.c339250569@nixpkgs.nixlore.dev>
In-Reply-To: <352@nixpkgs.nixlore.dev>
References: <352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352#issuecomment-339250569
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really should be made clearer in the docs (especially when nix-shell & nix-repl uses `NIX_PATH`, and I presume nix-build does as well). I completely thought nix-env would use `NIX_PATH`, and thus my OS pinning using a nixpkgs repository at /nix/nixpkgs and `NIX_PATH=nixpkgs=/nix/nixpkgs` would work. But now I need to figure out how to make `~/.nix-defexpr` point to `/nix/nixpkgs`.

I totally forgot that I knew about this a year ago: https://github.com/NixOS/nix/issues/993 So nix-env does use NIX_PATH if all channels are deleted. But beware of rogue channels! https://github.com/NixOS/nix/issues/1067
