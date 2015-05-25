From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Emacs Packages
Date: Mon, 25 May 2015 22:03:29 +0000
Message-ID: <7986.c105325080@nixpkgs.nixlore.dev>
In-Reply-To: <7986@nixpkgs.nixlore.dev>
References: <7986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7986#issuecomment-105325080
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hope this is not yet another case of silent package update.

No, this is yet another problem with the HTTP client library I'm using. The lesson is, "shell out to curl". :)

> The + prevents with pkgs.emacsPackages; [ ido-completing-read+ ]. with pkgs.emacsPackages; [ "ido-completing-read+" ] doesn't work either. No fault in the PR, but maybe a mangled name could be additionally provided, for convenience.

I already mangle package names with `@` in them (`@` -> `at`). I forgot some of the package names have `+`; I'll just add the same sort of mangling rule.

> I'm using a couple of marmalade packages. Probably not within the scope of this PR, but mentioning for completeness

Unfortunately, I can't track Marmalade. In order to have reproducible builds, I need the package repository to either keep old versions or point to the upstream source. ELPA does the former and MELPA does the latter. Marmalade does neither; packagers just upload tarballs ad-hoc, so there will never be a way for me to package Marmalade. (At least, not without falling prey to the silent update problem again.) This PR doesn't interfere with installing Marmalade packages through Emacs as usual, though. I also kept all the packages from Nixpkgs that weren't in MELPA, but in the long-term I think we should pressure maintainers to get their packages on MELPA (lower maintenance cost for us).
