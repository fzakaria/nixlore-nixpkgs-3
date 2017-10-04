From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gogs: Non-NixOS installations need manual rewriting of git hooks on upgrade
Date: Wed, 04 Oct 2017 22:00:04 +0000
Message-ID: <30048.c334302160@nixpkgs.nixlore.dev>
In-Reply-To: <30048@nixpkgs.nixlore.dev>
References: <30048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30048#issuecomment-334302160
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it seems that gogs installed via `nix-env -i` actually uses the `~/.nix-profile` link in the hooks, just as you predicted. Currently I however have a nix-installed wrapper for gogs on openSUSE that I basically use as a poor man's daemon which restarts it on failure. As this uses `${pkgs.gogs}` as a dependency I get the `/nix/store/...` path in the hooks instead. I initially also did this to prevent myself from running gogs directly (creating all those symlinks in the current directory), and to enforce using my wrapper that `cd`s to the right directory. While the symlink issue is gone, I still don't want to depend on it being installed in the `~/.nix-profile` and want it to work when started using `nix-shell -p gogs` of via a wrapper-script that refers to `${pkgs.gogs}`.

What would be the downsides of moving the `sed` based rewriting currently implemented in the NixOS module into the wrapper? (It would at least need some adapting, because it currently doesn't rewrite directories of the `~/.nix-profile` kind)
