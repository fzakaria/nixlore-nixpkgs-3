From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sil-fonts: added charis, doulos, and andika
Date: Sun, 14 Oct 2018 01:59:17 +0000
Message-ID: <48348.c429589887@nixpkgs.nixlore.dev>
In-Reply-To: <48348@nixpkgs.nixlore.dev>
References: <48348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48348#issuecomment-429589887
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost all good! It builds fine locally. Only one thing left from my original comment:

> You will need to [add yourself to `maintainers/maintainer-list.nix`]. (This is why the CI barked.)

[From the nixpkgs manual, Standard meta-attributes](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes)
> `maintainers`
> A list of names and e-mail addresses of the maintainers of this Nix expression. If you would like to be a maintainer of a package, you may want to add yourself to `maintainers/maintainer-list.nix` and write something like `[ stdenv.lib.maintainers.alice stdenv.lib.maintainers.bob ]`.

As there is no entry for `f--t` in the maintainers list, the current maintainer attribute on your three packages does not evaluate. You're in luck, since `-` is valid in identifiers you can use it there!

After you add yourself, may ask of you to squash your commits?

I missed that all the fonts were added in one commit. Not a big deal, and we can live with that, but in the future [it is preferred to have one commit per package](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches).
