From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Sun, 21 Feb 2016 02:08:34 +0000
Message-ID: <13134.c186720542@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-186720542
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `~/.nix-profile/share/mime`, there's only a directory called `packages`, which I believe belongs to the `keepassx` package I have installed, since `~/.nix-profile/share/mime` -> `/nix/store/2lrcfbrcf84smriiavh6aq7c47j0dwz7-all/share/mime` -> `/nix/store/inivr58sb8ayr4bib0a857h94rxcryvh-keepassx-0.4.4/share/mime`.

Secondly, `/nix/var/nix/profiles/default/share/mime` doesn't exist. This is because `/nix/var/nix/profiles/default/share` points to `/nix/store/hjmr907md69xyr862wq2nw2k25yn412p-git-2.1.4/share` and contains `emacs`, `git`, `git-core`, `git-gui`, `gitk`, `gitweb`, `info`, `locale`, and `man`.

Finally, `/run/current-system/sw/share/mime` is empty.
