From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-install` from the installation media unable to handle `builtins.fetchGit`
Date: Wed, 22 Jan 2020 22:43:31 +0000
Message-ID: <78127.c577421084@nixpkgs.nixlore.dev>
In-Reply-To: <78127@nixpkgs.nixlore.dev>
References: <78127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78127#issuecomment-577421084
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace hmm but imagine I an not running the installation media but my NixOS machine, not having `git` in `systemPackages`. Would `fetchGit` work if I do `nixos-rebuild` or not?

`fetchGit` needs the `git` executable. So it wouldn't work without it.
You can use `nix-shell -p git` to use nixos-rebuild or `nix-env -iA nixos.git`.
