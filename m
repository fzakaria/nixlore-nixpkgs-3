From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages: new and updates
Date: Wed, 06 Sep 2017 16:14:13 +0000
Message-ID: <29017.c327535222@nixpkgs.nixlore.dev>
In-Reply-To: <29017@nixpkgs.nixlore.dev>
References: <29017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29017#issuecomment-327535222
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is an application and should therefore be called directly from `all-packages.nix`, and not via `python-packages.nix`.

I respectfully disagree with that policy. I think things that use
language-specific build system should live near said language-specific
build system. Especially when autogeneration of those package
expressions is possible (and it clearly is possible for most Python
packages present in PyPi, it's just nobody got to implementing it yet).

Haskell, Emacs, Perl, etc use the opposite policy and refer to
applications from `all-packages.nix` with `*Packages.?*.package` when
needed (see, for instance, `git-annex`).

* Why does this policy for Python differs from policies used for
  Haskell, Emacs, Perl, etc?

It also makes little sense to move Python applications to
`all-packages.nix` for technical reasons:

* In `python-packages.nix` `callPackage` substitutes python deps, python
  programs use a lot of python deps. So it only makes sense to leave
  related packages there.

* For Python application that can work under different interpreter
  versions you have to select a single interpreter version in
  `all-packages.nix`. No such problem in `python-packages.nix`.

* You can always refer to any package from `all-packages.nix` with e.g.
  `mps-youtube = python3Packages.mps-youtube` if needed.

To be perfectly honest, I would prefer Python packages to live in a
single file sorted by attribute name, but technical arguments for that
get less and less valid with better SSDs and bigger RAM (unless the
included files are so tiny that `open(2)` costs much more than `read(2)`
followed by parsing).
