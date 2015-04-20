From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Preview: Emacs enhancements
Date: Mon, 20 Apr 2015 11:39:30 +0000
Message-ID: <7431.c94430208@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431#issuecomment-94430208
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice if the PR also added https://github.com/ttuegel/elpa2nix as a derivation so us other emacs maintainers have slightly easier access :)

When it was finished, it was going to go on Hackage, where it would be kept up-to-date automatically, but...

> I'm a bit concerned about keeping the package list up-to-date. I know melpa-unstable only keeps the most recent version (as was discussed above), but what about melpa-stable and gnu elpa, etc? If the package archives don't keep older versions around we may find ourselves with a regular source of broken packages, which could be especially problematic for stable branches of nixpkgs. My originally idea (which admittedly would only work for melpa) was to join their archive.json and recipes.json files to get the package metadata as well as the source info, and then build the archive from source using melpaBuild. This would circumvent any stale archive issues.

I hadn't considered that. The archives do not keep old versions, so what I'm doing simply won't work. And, as you point out, only MELPA exposes the information we need to build packages from the original source repositories; by my count, that's about half of the stable packages. Unless we want to mirror all these archives somewhere, there's really no way for us to capture all, or even most, of the available Emacs packages.
