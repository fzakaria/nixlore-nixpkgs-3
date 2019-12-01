From: "ahiaao" <ahiaao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NEW Athame-zsh
Date: Sun, 01 Dec 2019 22:11:00 +0000
Message-ID: <74804.c560166003@nixpkgs.nixlore.dev>
In-Reply-To: <74804@nixpkgs.nixlore.dev>
References: <74804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74804#issuecomment-560166003
X-GitHub-Login: ahiaao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend rereading [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md). Specifically the sections about commit messages and meta.description.

This does not seem to respect the directory structure. Maybe move pkgs/shells/zsh/athame-zsh.nix to pkgs/shells/zsh/zsh-athame/default.nix

athame and vimbed should probably be packaged separately.

Do you actually need to override zsh? The other zsh addons do not seem to need to do this.

Are you able to reference the patch you are applying in postPatch in the actual patch stage? Also are two of those lines in postPatch just comments? If so, then those should be removed.
