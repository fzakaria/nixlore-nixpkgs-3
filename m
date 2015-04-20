From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Preview: Emacs enhancements
Date: Mon, 20 Apr 2015 08:22:05 +0000
Message-ID: <7431.c94390668@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431#issuecomment-94390668
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thanks @ttuegel for working on this! I was going to start on my own version when I get back from my honeymoon, but you beat me to it :)

A couple comments:
1. It would be nice if the PR also added https://github.com/ttuegel/elpa2nix as a derivation so us other emacs maintainers have slightly easier access :)
2. I'm a bit concerned about keeping the package list up-to-date. I know melpa-unstable only keeps the most recent version (as was discussed above), but what about melpa-stable and gnu elpa, etc? If the package archives don't keep older versions around we may find ourselves with a regular source of broken packages, which could be especially problematic for stable branches of nixpkgs. My originally idea (which admittedly would only work for melpa) was to join their `archive.json` and `recipes.json` files to get the package metadata as well as the source info, and then build the archive from source using `melpaBuild`. This would circumvent any stale archive issues.
