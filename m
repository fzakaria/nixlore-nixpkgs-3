From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zathura: 0.4.4 -> 0.4.5 and plugins update
Date: Sun, 22 Mar 2020 14:55:17 +0000
Message-ID: <81124.c602220596@nixpkgs.nixlore.dev>
In-Reply-To: <81124@nixpkgs.nixlore.dev>
References: <81124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81124#issuecomment-602220596
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that using upstream's hashes is awesome, but I tend to like the idea of using `fetchFromGitLab` vs `fetchurl` because automatic updates (not yet implemented) could use that to automatically check for new updates. I'm planning my self to work on this in the summer.

In this case, it would not be possible to reuse upstream hashes because nix doesn't support SHA2. The way I see it, using the released tarballs should provide a better long term reproducibility. The other problem with `fetchGitLab` in zathura is that despite it using `fetchurl` under the hood, its tarballs can not be mirrored by the tarballs.nixos.org, as it appears:
```
nix-repl> import <nixpkgs/maintainers/scripts/find-tarballs.nix> { expr = (import <nixpkgs> {}).zathura; }  
[ ]
```
I think your idea of having faster than repology updates will hit this issue as well and it would require a major refactoring of how `zathura` is defined. So, I think, we better use the stable tarballs where possible for now and leave the refactoring for a separate PR.

*addition: after writing this, I found out that I made few mistakes here: 1) fetchGitLab is based on `fetchzip` and not `fetchurl` 2) I was evaluating zathura on x86_64-drawin, this is why the list is empty, for correct evaluation see my next message*
