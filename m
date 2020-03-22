From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zathura: 0.4.4 -> 0.4.5 and plugins update
Date: Sun, 22 Mar 2020 18:35:47 +0000
Message-ID: <81124.c602252528@nixpkgs.nixlore.dev>
In-Reply-To: <81124@nixpkgs.nixlore.dev>
References: <81124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81124#issuecomment-602252528
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I'm not sure I've managed to follow. So I'll address all my misunderstandings here:

> @doronbehar Here is a zathura_core attribute (inside a private scope):

What was the original motive / reason for which you suggested to change the attribute to `zathura`?

> In this case, it would not be possible to reuse upstream hashes because nix doesn't support SHA2. 

So we (almost) always use `sha256` and upstream uses sha-2 - I understand why that idea of using upstream's hashes is irrelevant :+1: . But I don't understand what makes these tarballs as more reproducible.

> The way I see it, using the released tarballs should provide a better long term reproducibility.

You mean it'll be more reproducible **because**:

> its tarballs can not be mirrored by the tarballs.nixos.org.

?

> I think your idea of having faster than repology updates will hit this issue as well and it would require a major refactoring of how zathura is defined. So, I think, we better use the stable tarballs where possible for now and leave the refactoring for a separate PR.

I'm didn't refer to "faster than repology updates", I only meant I intend to contribute to the repology project by parsing nixpkgs for derivations that use `fetchFromGitHub` (or `GitLab`) and update the latest version (in repology) according to the latest release - without waiting for another distro to do it. Hence I don't see how using `fetchurl` vs `fetchFromGitLab` introduces a major refactoring.
